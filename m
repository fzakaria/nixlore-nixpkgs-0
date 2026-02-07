From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 07 Feb 2026 00:34:26 +0000
Message-ID: <487711.rc2776535912@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2776465153@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2776465153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2776535912
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,122 @@
> [...]
> +  # Electron running on the host machine
> +  buildInputs = [
> +    electron.electronWrapHook
> +  ];
> +
> +  env = {
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +    npm_config_nodedir = electron.headers;

I see, I'll fix that
