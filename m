From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovr: init 0.18.0.
Date: Tue, 24 Mar 2026 16:51:57 +0000
Message-ID: <502466.rc2982978645@nixpkgs.nixlore.dev>
In-Reply-To: <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
References: <502466@nixpkgs.nixlore.dev> <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502466#discussion_r2982978645
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovr/package.nix b/pkgs/by-name/lo/lovr/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "An open source framework for rapidly building immersive 3D experiences";
> +    homepage = "https://lovr.org";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ crertel ];
> +    platforms = [ "x86_64-linux" ];

Is this accurate or is it aarch64 compatible too? What about Darwin?
