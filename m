From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3pystatus: 3.35-unstable-2025-06-24 -> 3.35-unstable-2026-04-21
Date: Mon, 29 Jun 2026 08:33:00 +0000
Message-ID: <536392.rc3490310589@nixpkgs.nixlore.dev>
In-Reply-To: <536392.patch.feaf293791c3@nixpkgs.nixlore.dev>
References: <536392@nixpkgs.nixlore.dev> <536392.patch.feaf293791c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536392#discussion_r3490310589
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
> @@ -44,10 +44,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  disabledTests = [
> +    "test_active_output"
> +    "test_empty_output"
> +    "test_error_output"
> +    "test_format_includes_room_alias"
> +  ];
>  
>    propagatedBuildInputs =

We are migrating off the old patterns for the python derivations, to use `pyproject` & `dependencies`.

```suggestion
  dependencies =
```
