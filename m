From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 23:13:12 +0000
Message-ID: <457204.rc2482923448@nixpkgs.nixlore.dev>
In-Reply-To: <457204.rc2482916442@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev> <457204.rc2482916442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#discussion_r2482923448
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -26,6 +26,8 @@
>    quickTest ? false,
>    # Don't try to eval packages marked as broken.
>    includeBroken ? false,
> +  # Customize the config used to evaluate nixpkgs
> +  extraNixpkgsConfig ? { },

Ok, understood!
