From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdarr-node: Missing CCExtractor
Date: Fri, 03 Apr 2026 10:51:40 +0000
Message-ID: <505669.c4182983851@nixpkgs.nixlore.dev>
In-Reply-To: <505669@nixpkgs.nixlore.dev>
References: <505669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505669#issuecomment-4182983851
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm unsure how to do this without flakes (this system using channels, no flakes). I tried:
```nix
nix.nixPath = [
    "nixpkgs=github:Mistyytm/nixpkgs/fix-tdarr-module-bugs"
  ];
```
in my _configuration.nix_ but I'm unsure if this triggers.
