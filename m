From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Fri, 02 Oct 2026 09:42:20 +0000
Message-ID: <432725.rc4164579784@nixpkgs.nixlore.dev>
In-Reply-To: <432725.rc3109970225@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.rc3109970225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4164579784
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  meta = {
> +    description = "Gazebo Sim tools collection";
> +    homepage = "https://gazebosim.org/";
> +    downloadPage = "https://github.com/gazebosim/gz-tools";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +    platforms = lib.platforms.all;

Currently, that's not how this works. `platforms = lib.platforms.all` only means "is it buildable on this platform?" rather than "we only want it to be buildable on this platform". It stays.
