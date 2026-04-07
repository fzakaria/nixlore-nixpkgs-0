From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] simplyplural-cli: init at 0.1.1
Date: Tue, 07 Apr 2026 14:52:58 +0000
Message-ID: <499520.rc3045863285@nixpkgs.nixlore.dev>
In-Reply-To: <499520.rc3040380830@nixpkgs.nixlore.dev>
References: <499520@nixpkgs.nixlore.dev> <499520.rc3040380830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499520#discussion_r3045863285
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplyplural-cli/package.nix b/pkgs/by-name/si/simplyplural-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +python3Packages.buildPythonApplication {
> +  pname = "simplyplural-cli";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "SiteRelEnby";
> +    repo = "simplyplural-cli";
> +    rev = "v0.1.1";

You need to make the whole attrset recursive with the `rec` keyword on line 7
