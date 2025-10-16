From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [perl-updates] Fix cross compilations of perl and modules required for nixos-container
Date: Thu, 16 Oct 2025 08:09:55 +0000
Message-ID: <452218.c3409709986@nixpkgs.nixlore.dev>
In-Reply-To: <452218@nixpkgs.nixlore.dev>
References: <452218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452218#issuecomment-3409709986
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Attempt to reload Scalar/Util.pm aborted.
Compilation failed in require at /nix/store/mgzbr737rwk9k80nfcgr40mk69n5kf39-perl-aarch64-unknown-linux-gnu-5.42.0/lib/perl5/5.42.0/aarch64-linux/Data/Dumper.pm line 285.
Couldn't run Build.PL:  at lib/Module/Build/Compat.pm line 341.
```
While building Module-Build-Tiny.
nixos-containers doesn't depend on this anymore, but I go to fix probably
