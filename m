From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criticalup: init at 1.6.0
Date: Thu, 20 Aug 2026 10:46:37 +0000
Message-ID: <551790.rc3820819619@nixpkgs.nixlore.dev>
In-Reply-To: <551790.rc3785869298@nixpkgs.nixlore.dev>
References: <551790@nixpkgs.nixlore.dev> <551790.rc3785869298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551790#discussion_r3820819619
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criticalup/package.nix b/pkgs/by-name/cr/criticalup/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  __structuredAttrs = true;
> +  pname = "criticalup";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ferrocene";
> +    repo = "criticalup";
> +    rev = "v${finalAttrs.version}";

@coolcuber thank you for the suggestion, adjusted accordingly.
