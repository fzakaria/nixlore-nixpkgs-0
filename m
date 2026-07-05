From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Sun, 05 Jul 2026 11:46:49 +0000
Message-ID: <537035.rc3524840218@nixpkgs.nixlore.dev>
In-Reply-To: <537035.rc3511414784@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev> <537035.rc3511414784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#discussion_r3524840218
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alcobar/default.nix b/pkgs/development/ocaml-modules/alcobar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    uucp
> +    uunf
> +  ];
> +  doCheck = lib.versionAtLeast ocaml.version "5.0";
> +
> +  meta = {
> +    description = "Crowbar with an Alcotest-compatible API";
> +    homepage = "https://github.com/samoht/alcobar";

I added `changelog` using `finalAttrs.version` for now (see above regarding fetchFromGitHub):

```
    changelog = "https://github.com/samoht/alcobar/blob/v${finalAttrs.version}/CHANGES.md";
```
