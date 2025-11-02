From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.25 -> 1.0.35 (built from source)
Date: Sun, 02 Nov 2025 15:04:47 +0000
Message-ID: <457816.c3478029548@nixpkgs.nixlore.dev>
In-Reply-To: <457816@nixpkgs.nixlore.dev>
References: <457816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457816#issuecomment-3478029548
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`autoPatchelfHook` is important actually.
```
[nix-shell:~/.cache/nixpkgs-review/pr-457816]$ ./results/opencode-x86_64-linux/bin/opencode
Could not start dynamically linked executable: ./results/opencode-x86_64-linux/bin/opencode
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
