From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 3x-ui: init at 3.6.0
Date: Sun, 30 Aug 2026 23:03:47 +0000
Message-ID: <551655.rc3890792158@nixpkgs.nixlore.dev>
In-Reply-To: <551655.rc3889386294@nixpkgs.nixlore.dev>
References: <551655@nixpkgs.nixlore.dev> <551655.rc3889386294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551655#discussion_r3890792158
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3x-ui/package.nix b/pkgs/by-name/_3/_3x-ui/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +}:
> +let
> +  version = "3.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "MHSanaei";
> +    repo = "3x-ui";
> +    rev = "v${version}";

Done
