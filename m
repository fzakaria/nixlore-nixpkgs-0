From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move forAllSystems from flake.nix into lib
Date: Fri, 12 Sep 2025 18:33:50 +0000
Message-ID: <442438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442438
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty much all flake tutorials sooner or later tell you to define a function like:

```nix
forAllSystems = lib.genAttrs lib.systems.flakeExposed;
```

I just figured out, that this is even [defined and used in the nixpkgs flake itself](https://github.com/NixOS/nixpkgs/blob/933a760f7b5fd3b5cf4c209f34d6dec3899d7186/flake.nix#L12).

I mean... if we find it so useful that we use it ourselves, why do we not move it into `lib` so it is reusable in flakes that use nixpkgs as dependency anyway?

Is there a reason not to do this? I would be happy to provide a pull request.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442438
