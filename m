From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.8
Date: Sat, 09 Aug 2025 01:27:11 +0000
Message-ID: <432031.rc2264182451@nixpkgs.nixlore.dev>
In-Reply-To: <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev> <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031#discussion_r2264182451
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "flytectl";
> +  version = "0.9.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "flyteorg";
> +    repo = "flyte";
> +    tag = "flytectl/v${finalAttrs.version}";

It looks like the upstream no longer uses the `flytectl/` as the tag prefix.
