From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixhist: init at 1.0.0
Date: Fri, 06 Feb 2026 14:00:30 +0000
Message-ID: <485259.rc2774303103@nixpkgs.nixlore.dev>
In-Reply-To: <485259.patch.cbaf40d41211@nixpkgs.nixlore.dev>
References: <485259@nixpkgs.nixlore.dev> <485259.patch.cbaf40d41211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485259#discussion_r2774303103
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixhist/package.nix b/pkgs/by-name/ni/nixhist/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "A TUI for viewing, comparing, and managing NixOS generations";
> +    homepage = "https://github.com/daskladas/nixhist";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];
> +    mainProgram = "nixhist";
> +    platforms = lib.platforms.linux;

Could lib.platforms.unix be considered?
