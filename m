From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Fri, 19 Jun 2026 20:15:20 +0000
Message-ID: <525608.rc3444421001@nixpkgs.nixlore.dev>
In-Reply-To: <525608.rc3429211254@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.rc3429211254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3444421001
X-GitHub-Login: Pandapip1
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

Generally speaking, if the program theoretically builds on a platform, you should include it in the platforms list even if it's not tested. If it turns out it doesn't work on a platform, you keep it in the platforms list but mark it as `broken` on that platform. Not sure this is documented anywhere but this seems to be de facto procedure.
