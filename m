From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 20:07:45 +0000
Message-ID: <487711.rc3494419027@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3494206192@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3494206192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3494419027
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,166 @@
> [...]
> +  #...
> +}
> +```
> +#### `dontWrapElectron` {#electron-wrap-hook-dont}
> +
> +Control whether the hook is ran or not. Defaults to `false`.
> +
> +If set to false, the hook will not do any detection.

Thanks. It used to be opposite, a `doElectronWrap`, but then I changed it since most hook configs are `dont*`
