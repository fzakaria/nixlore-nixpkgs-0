From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Fri, 04 Dec 2026 22:15:58 +0000
Message-ID: <432526.rc4806636824@nixpkgs.nixlore.dev>
In-Reply-To: <432526.rc4178717780@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.rc4178717780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4806636824
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  separateDebugInfo = true;
> +
> +  strictDeps = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "sdformat";

Still not resolved
