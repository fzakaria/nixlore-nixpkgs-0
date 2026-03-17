From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searchix: 0.4.4 -> 0.4.5
Date: Tue, 17 Mar 2026 13:18:21 +0000
Message-ID: <499349.c4074896202@nixpkgs.nixlore.dev>
In-Reply-To: <499349@nixpkgs.nixlore.dev>
References: <499349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499349#issuecomment-4074896202
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499349`
Commit: [`9a21434765d0fc0068c1418ad66745b8fbb90fde`](https://github.com/NixOS/nixpkgs/commit/9a21434765d0fc0068c1418ad66745b8fbb90fde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a21434765d0fc0068c1418ad66745b8fbb90fde..pull/499349/head))
Merge: [`31e933a9be2b21f807f09c29dd900ae7eba8dd20`](https://github.com/NixOS/nixpkgs/commit/31e933a9be2b21f807f09c29dd900ae7eba8dd20)

Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/23195821383

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- searchix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- searchix

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- searchix

---

Error logs: `x86_64-darwin`

searchix
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	alin.ovh/searchix/cmd/searchix-web	[no test files]
checkPhase completed in 56 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-4452-245010056/ in /nix/store/jhhjc61p2m9gak5bk1804xxb9c979sbm-searchix-0.4.5...
patching script interpreter paths in /nix/store/jhhjc61p2m9gak5bk1804xxb9c979sbm-searchix-0.4.5
stripping (with command strip and flags -S) in  /nix/store/jhhjc61p2m9gak5bk1804xxb9c979sbm-searchix-0.4.5/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.4.5 in the output of the command /nix/store/jhhjc61p2m9gak5bk1804xxb9c979sbm-searchix-0.4.5/bin/searchix-web version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x713</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- searchix

---

Error logs: `aarch64-darwin`

searchix
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	alin.ovh/searchix/cmd/searchix-web	[no test files]
checkPhase completed in 39 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-2968-441722218/ in /nix/store/aj30a2n53gnjj704wvblx9a4kybpn1h6-searchix-0.4.5...
patching script interpreter paths in /nix/store/aj30a2n53gnjj704wvblx9a4kybpn1h6-searchix-0.4.5
stripping (with command strip and flags -S) in  /nix/store/aj30a2n53gnjj704wvblx9a4kybpn1h6-searchix-0.4.5/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.4.5 in the output of the command /nix/store/aj30a2n53gnjj704wvblx9a4kybpn1h6-searchix-0.4.5/bin/searchix-web version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x5b8</pre>
