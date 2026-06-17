From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Wed, 17 Jun 2026 21:16:30 +0000
Message-ID: <525608.rc3431519278@nixpkgs.nixlore.dev>
In-Reply-To: <525608.rc3429211254@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.rc3429211254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3431519278
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Feature-rich TUI client for Discord, written in Rust";
> +    homepage = "https://github.com/chojs23/concord";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ Simon-Weij ];
> +    platforms = lib.platforms.linux;

I have not tested this package on MacOS, and can't verify if it works fine there, should I remove this line anyways?
