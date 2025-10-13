From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chez: unconditional runtime crash on Darwin architectures
Date: Mon, 13 Oct 2025 02:03:10 +0000
Message-ID: <451203.c3395634258@nixpkgs.nixlore.dev>
In-Reply-To: <451203@nixpkgs.nixlore.dev>
References: <451203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451203#issuecomment-3395634258
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, nice, verbose output is actually quite helpful in this case.
```
matt: ~/staging/nixpkgs (my-chez-wip) $ ./result/lib/csv10.2.0/ta6osx/scheme --verbose
trying /nix/store/mhnlzy1g7biqqlm91h5nvqz6hb2k6bvy-chez-scheme-10.2.0/lib/csv10.2.0/ta6osx/scheme.boot...opened
/nix/store/mhnlzy1g7biqqlm91h5nvqz6hb2k6bvy-chez-scheme-10.2.0/lib/csv10.2.0/ta6osx/scheme.boot is for Version 0.0.0-pre-release.20; need Version 10.2.0
trying /nix/store/mhnlzy1g7biqqlm91h5nvqz6hb2k6bvy-chez-scheme-10.2.0/lib/csv10.2.0/ta6osx/../lib/csv10.2.0/ta6osx/scheme.boot...cannot open
trying /nix/store/mhnlzy1g7biqqlm91h5nvqz6hb2k6bvy-chez-scheme-10.2.0/lib/csv10.2.0/ta6osx/../../boot/ta6osx/scheme.boot...cannot open
no compatible scheme.boot found
cannot find compatible scheme.boot in search path
  "%x:%x/../lib/csv%v/%m:%x/../../boot/%m"
zsh: abort      ./result/lib/csv10.2.0/ta6osx/scheme --verbose
```
