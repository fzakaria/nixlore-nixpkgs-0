From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.stable: 2.31.4 -> 2.34.6
Date: Tue, 14 Apr 2026 14:05:42 +0000
Message-ID: <505121.c4244512110@nixpkgs.nixlore.dev>
In-Reply-To: <505121@nixpkgs.nixlore.dev>
References: <505121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505121#issuecomment-4244512110
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one can be built by
```bash
nix build -f pkgs/top-level/release.nix release-checks
```
(if you have enough RAM), but I think it was just bad luck that we used this option in this job as a CI-check, basically.  I don't see anything else similar in that job:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/nixpkgs-basic-release-checks.nix
