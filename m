From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove outdated conditional logic
Date: Fri, 18 Jul 2025 23:36:03 +0000
Message-ID: <426524.rc2217038865@nixpkgs.nixlore.dev>
In-Reply-To: <426524.patch.909ba2700c69@nixpkgs.nixlore.dev>
References: <426524@nixpkgs.nixlore.dev> <426524.patch.909ba2700c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426524#discussion_r2217038865
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -812,18 +807,10 @@ let
> [...]
> -        else
> -          {
> -            use_qt = false;
> -          }
> -      )
> +      // {
> +        use_qt5 = false;
> +        use_qt6 = false;

Should I leave these in their own block, or should I merge it with the previous one?
