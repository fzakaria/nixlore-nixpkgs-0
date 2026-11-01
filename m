From: "judaew" <judaew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.custom-css: init at unstable-2026-09-14
Date: Sun, 01 Nov 2026 17:43:43 +0000
Message-ID: <581608.c6561553147@nixpkgs.nixlore.dev>
In-Reply-To: <581608@nixpkgs.nixlore.dev>
References: <581608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581608#issuecomment-6561553147
X-GitHub-Login: judaew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this plugin in my own Emacs for several weeks via:

```nix
services.emacs = {
  enable = true;
  package = epkgs.emacsWithPackages (e: [
    (epkgs.callPackage ../path-to/../custom-css/package.nix {})
  ]);
};
```
