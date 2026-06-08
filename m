From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] licomp-toolkit: init at 0.5.20
Date: Mon, 08 Jun 2026 13:05:46 +0000
Message-ID: <529429.rc3373401252@nixpkgs.nixlore.dev>
In-Reply-To: <529429.rc3371806726@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev> <529429.rc3371806726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429#discussion_r3373401252
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foss-flame/default.nix b/pkgs/development/python-modules/foss-flame/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  spdx-license-list,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "foss-flame";
> +  version = "0.21.8";
> +  __structuredAttrs = true;
> +  pyproject = true;

`nix-init` put `__structuredAttrs` there and I don't have a personal preference, so I prefer that we keep it as-is. Also, there is no consensus around where to put it AFAIK, so according to the [contribution guildeline](https://github.com/NixOS/nixpkgs/blob/4ed9d7b68ad32782aa59de145067bf8209371ed7/CONTRIBUTING.md#syntax):

> - Any style choices not covered here but that can be expressed as general rules should be left at the discretion of the authors of changes and _not_ commented in reviews.
>   The purpose of this is:
>    - to avoid churn as contributors with different style preferences undo each other's changes,
>    - to ensure that style rules are written down and consistent (and can thus be followed when authoring changes, reducing review cycles),
>    - and to encourage reviews to focus on more impactful considerations.
