From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ast-metrics: init at 0.43.1
Date: Mon, 02 Nov 2026 18:56:52 +0000
Message-ID: <562000.rc4446471027@nixpkgs.nixlore.dev>
In-Reply-To: <562000.patch.4731bf2fcc74@nixpkgs.nixlore.dev>
References: <562000@nixpkgs.nixlore.dev> <562000.patch.4731bf2fcc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562000#discussion_r4446471027
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-metrics/package.nix b/pkgs/by-name/as/ast-metrics/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.43.1";
> +  vendorHash = "sha256-UPJAFe3Y+3nLKSMa0ZKm/o0PwhxsBmfI9OVPhWk8Cpw=";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ast-metrics";
> +    repo = "ast-metrics";
> +    rev = "refs/tags/v${finalAttrs.version}";

`tag = "v${finalAttrs.version}";`
