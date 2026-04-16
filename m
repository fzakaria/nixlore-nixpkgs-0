From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrtag: 0.20.0 -> 0.31.0
Date: Thu, 16 Apr 2026 07:14:23 +0000
Message-ID: <510137.c4258094115@nixpkgs.nixlore.dev>
In-Reply-To: <510137@nixpkgs.nixlore.dev>
References: <510137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510137#issuecomment-4258094115
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510137`
Commit: [`413165608b768ed342a70041f7c8722ec80f16ef`](https://github.com/NixOS/nixpkgs/commit/413165608b768ed342a70041f7c8722ec80f16ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/413165608b768ed342a70041f7c8722ec80f16ef..pull/510137/head))
Merge: [`b236db974b9534695114ba0db9b12288dd437a8e`](https://github.com/NixOS/nixpkgs/commit/b236db974b9534695114ba0db9b12288dd437a8e)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/24496985278

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wrtag

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wrtag

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wrtag

---

Error logs: `x86_64-darwin`

wrtag
<pre>            	barcode       [empty]                  [empty]
            	media format  Digital Media            Digital Media
            	track 1       Alarms                   Jeff Mills – Alarms
            	track 2       The Bells                Jeff Mills – The Bells
            	track 3       The Bells (Festival mix) Jeff Mills – The Bells (Festival mix)
            &gt; exec find albums/
            [stdout]
            albums
            albums/Kat Moda
            albums/Kat Moda/1.flac
            albums/Kat Moda/2.flac
            albums/Kat Moda/3.flac
            albums/Kat Moda/cover.png
            &gt; cmp stdout exp-layout
            &gt; ! exists &#x27;albums/Kat Moda/cover.PNG&#x27;
            FAIL: testdata/scripts/cover-extension-lowercase.txtar:21: file $WORK/albums/Kat Moda/cover.PNG unexpectedly exists

FAIL
FAIL	go.senan.xyz/wrtag/cmd/wrtag	30.917s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wrtag

---

Error logs: `aarch64-darwin`

wrtag
<pre>            	barcode       [empty]                  [empty]
            	media format  Digital Media            Digital Media
            	track 1       Alarms                   Jeff Mills – Alarms
            	track 2       The Bells                Jeff Mills – The Bells
            	track 3       The Bells (Festival mix) Jeff Mills – The Bells (Festival mix)
            &gt; exec find albums/
            [stdout]
            albums
            albums/Kat Moda
            albums/Kat Moda/1.flac
            albums/Kat Moda/2.flac
            albums/Kat Moda/3.flac
            albums/Kat Moda/cover.png
            &gt; cmp stdout exp-layout
            &gt; ! exists &#x27;albums/Kat Moda/cover.PNG&#x27;
            FAIL: testdata/scripts/cover-extension-lowercase.txtar:21: file $WORK/albums/Kat Moda/cover.PNG unexpectedly exists

FAIL
FAIL	go.senan.xyz/wrtag/cmd/wrtag	5.169s
FAIL</pre>
