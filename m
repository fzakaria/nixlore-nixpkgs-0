From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.pygls: fails to import on nixos
Date: Wed, 27 Aug 2025 04:36:38 +0000
Message-ID: <437182.c3226708289@nixpkgs.nixlore.dev>
In-Reply-To: <437182@nixpkgs.nixlore.dev>
References: <437182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437182#issuecomment-3226708289
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use
```nix
users.users.alice.packages = [
   ...
  (python313.withPackages (ps: with ps; [ pygls ]))
];
```
