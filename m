From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata-tray: init at 0.7.1
Date: Mon, 24 Nov 2025 15:35:32 +0000
Message-ID: <458994.rc2556773002@nixpkgs.nixlore.dev>
In-Reply-To: <458994.rc2556140962@nixpkgs.nixlore.dev>
References: <458994@nixpkgs.nixlore.dev> <458994.rc2556140962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458994#discussion_r2556773002
X-GitHub-Login: SuperSandro2000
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

Yeah, true but we usually avoid this for simplicity as hydra only really cares about linux + darwin.
