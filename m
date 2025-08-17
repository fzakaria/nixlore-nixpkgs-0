From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 18:14:48 +0000
Message-ID: <434360.rc2280972590@nixpkgs.nixlore.dev>
In-Reply-To: <434360.rc2280966192@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.rc2280966192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2280972590
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchradicle/default.nix b/pkgs/build-support/fetchradicle/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +lib.makeOverridable (
> +  {
> +    repo,
> +    node ? null,
> +    rev ? null,
> +    tag ? null,
> +    seed ? "https://seed.radicle.xyz",

In any instance, I wouldn't try to be smart with shortnames or such!
