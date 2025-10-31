From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 23:12:16 +0000
Message-ID: <457204.rc2482920726@nixpkgs.nixlore.dev>
In-Reply-To: <457204.rc2482875177@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev> <457204.rc2482875177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#discussion_r2482920726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/attrpaths.nix b/ci/eval/attrpaths.nix
> @@ -18,6 +18,7 @@
>    lib ? import (path + "/lib"),
>    trace ? false,
>    path ? ./../..,
> +  extraNixpkgsConfig ? "{}",

Good idea, done.

For `attrpaths.nix` it might be still worth to give `extraNixpkgsConfigJson` a default value, right?
