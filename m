From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 07 Feb 2026 19:38:09 +0000
Message-ID: <487711.rc2777978804@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2777303228@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2777303228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2777978804
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,122 @@
> +# electron.electronWrapHook {#electron-wrap-hook}
> +
> +Hook for wrapping Electron-based packages.

Why? This is not really ever done. The reason is always the same: so that Nixpkgs maintainers can change how builds across Nixpkgs are done by editing one file.
