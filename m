From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Wed, 27 Aug 2025 05:55:39 +0000
Message-ID: <435930.c3226827411@nixpkgs.nixlore.dev>
In-Reply-To: <435930@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#issuecomment-3226827411
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Almost there. When I see the tests passing I'll merge.

@philiptaron I did the last changes you asked. When I try to build the package locally, it am receiving an error from default.nix url parameter, that I did not touch at all...

```
nix-build -A fetchNextcloudApp.tests
error: cannot evaluate a function that has an argument without a value ('url')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.
       at /home/static/workspace_sd/nixpkgs/pkgs/build-support/fetchnextcloudapp/default.nix:9:3:
            8| {
            9|   url,
             |   ^
           10|   hash ? "",
```
