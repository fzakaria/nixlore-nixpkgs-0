From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_windtrap: init at 0.1.0; ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0; ocamlPackages.k7: init at 0.9.0; ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Fri, 06 Nov 2026 14:35:45 +0000
Message-ID: <583240.c6687346131@nixpkgs.nixlore.dev>
In-Reply-To: <583240@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240#issuecomment-6687346131
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl should we add `{ withTypegist = false; withBrr = false; }` to the `pkgs/top-level/ocaml-packages.nix` similar to `mdx`? These features aren’t needed for these packages.

```nix
        mdx = callPackage ../development/ocaml-modules/mdx {
          logs = logs.override {
            jsooSupport = false;
            lwtSupport = false;
          };
        };
```
