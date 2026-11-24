From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.gtk: remove duplicate darwin flag
Date: Tue, 24 Nov 2026 18:19:28 +0000
Message-ID: <592520.c7140482031@nixpkgs.nixlore.dev>
In-Reply-To: <592520@nixpkgs.nixlore.dev>
References: <592520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592520#issuecomment-7140482031
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: Refusing to evaluate package 'gtk+-2.24.33' in /Users/ece/git/Nix/nixpkgs/pkgs/by-name/gt/gtk2/package.nix:155 because it has problems:
       - broken: gtk2 will be removed because because its final release 2.24.33 happened in December 2020.
       Packages using it should be migrated to gtk3 or gtk4 before NixOS 27.05.
        (https://github.com/NixOS/nixpkgs/issues/410814)

       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             "gtk+".broken = "warn"; # or "ignore"
           };
         }
```
