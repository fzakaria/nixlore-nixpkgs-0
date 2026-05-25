From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 25 May 2026 12:12:03 +0000
Message-ID: <487711.rc3298062669@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3296596975@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3296596975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3298062669
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,149 @@
> [...]
> +  };
> +
> +  npmConfigHook = pnpmConfigHook;
> +
> +  # Must be in buildInputs since the Electron is the
> +  # Electron running on the host machine
> +  buildInputs = [
> +    electron.electronWrapHook

You're probably thinking of something like this, right?
https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4041809050
