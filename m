From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lifeograph: 3.0.4 -> 3.1.4
Date: Sun, 09 Aug 2026 21:00:18 +0000
Message-ID: <546684.rc3745252419@nixpkgs.nixlore.dev>
In-Reply-To: <546684.rc3745227621@nixpkgs.nixlore.dev>
References: <546684@nixpkgs.nixlore.dev> <546684.rc3745227621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546684#discussion_r3745252419
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
> @@ -1,47 +1,51 @@
> [...]
> -    url = "https://git.launchpad.net/lifeograph";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-Zo3bMIAao055YhhIFR8AH43lMi6T82PrcYR3Cis/yK0=";
> +  src = fetchFromGitLab {
> +    owner = "bilheps";
> +    repo = "lifeograph";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-EliJ77EoPDE78UNtfsyeQRMB1VlBuh70KblZYgcz1mU=";

I don't quite understand—isn't `meta.homepage` already set to that link?
