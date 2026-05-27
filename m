From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] createrepo-rs: init at 0.1.8
Date: Wed, 27 May 2026 19:30:34 +0000
Message-ID: <524765.rc3313346645@nixpkgs.nixlore.dev>
In-Reply-To: <524765.patch.94de11fe5ffa@nixpkgs.nixlore.dev>
References: <524765@nixpkgs.nixlore.dev> <524765.patch.94de11fe5ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524765#discussion_r3313346645
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/createrepo-rs/package.nix b/pkgs/by-name/cr/createrepo-rs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    description = "Pure Rust RPM repository metadata generator — dnf/yum-compatible, zero FFI";
> +    homepage = "https://github.com/jamesarch/createrepo_rs";
> +    changelog = "https://github.com/jamesarch/createrepo_rs/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "createrepo_rs";
> +    maintainers = [ ];

Nixpkgs already has a lot of orphan packages. Adding another one isn't a good idea. Consider becoming its maintainer (with the responsibilities and used time that comes with it) or find someone to adopt the package.
