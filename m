From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 15:54:34 +0000
Message-ID: <487045.c3867447912@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3867447912
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the project uses custom versions of luajit and luajson
curl is static, because otherwise it wouldn't load when starting steam:

```log
[13:21.097] BOOTSTRAP-ERROR Failed to load Millennium library: /home/trivaris/.local/share/Steam/ubuntu12_32/steam-runtime/pinned_libs_32/libcurl.so.4: version `CURL_OPENSSL_4' not found (required by /nix/store/d74hhn4kays9r1mqgkcla10hsm1yx8m9-millennium-2.34.0/lib/libmillennium_x86.so)
```
