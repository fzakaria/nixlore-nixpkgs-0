From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] createrepo-rs: init at 0.1.8
Date: Wed, 27 May 2026 19:30:54 +0000
Message-ID: <524765.rc3313348854@nixpkgs.nixlore.dev>
In-Reply-To: <524765.patch.94de11fe5ffa@nixpkgs.nixlore.dev>
References: <524765@nixpkgs.nixlore.dev> <524765.patch.94de11fe5ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524765#discussion_r3313348854
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/createrepo-rs/package.nix b/pkgs/by-name/cr/createrepo-rs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "createrepo-rs";
> +  version = "0.1.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "jamesarch";
> +    repo = "createrepo_rs";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Tag is preferred over rev.
