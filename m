From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Thu, 02 Jul 2026 08:02:33 +0000
Message-ID: <537035.rc3511414784@nixpkgs.nixlore.dev>
In-Reply-To: <537035.patch.4e5ec8423ee2@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev> <537035.patch.4e5ec8423ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#discussion_r3511414784
X-GitHub-Login: GaetanLepage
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

```suggestion
    homepage = "https://github.com/samoht/alcobar";
    changelog = "https://github.com/samoht/alcobar/blob/${finalAttrs.src.tag}/CHANGES.md";
```
(if you switch to `fetchFromGitHub`)
