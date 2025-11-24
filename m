From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata-tray: init at 0.7.1
Date: Mon, 24 Nov 2025 12:39:20 +0000
Message-ID: <458994.rc2556140962@nixpkgs.nixlore.dev>
In-Reply-To: <458994.patch.708ffb66ab85@nixpkgs.nixlore.dev>
References: <458994@nixpkgs.nixlore.dev> <458994.patch.708ffb66ab85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458994#discussion_r2556140962
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata-tray/package.nix b/pkgs/by-name/ka/kanata-tray/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Tray Icon for Kanata";
> +    homepage = "https://github.com/rszyma/kanata-tray";
> +    changelog = "https://github.com/rszyma/kanata-tray/releases/tag/v${finalAttrs.version}";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ auscyber ];
> +    platforms = platforms.unix;

This should be `platforms.linux ++ platforms.darwin` to avoid the BSDs, cygwin, etc.
