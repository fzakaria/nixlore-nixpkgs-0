From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 07 Feb 2026 19:38:56 +0000
Message-ID: <487711.rc2777979407@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2777303228@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2777303228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2777979407
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,122 @@
> +# electron.electronWrapHook {#electron-wrap-hook}
> +
> +Hook for wrapping Electron-based packages.

No one has written why one would use `rustBuildHook; it's mostly self-evident for multiple reasons.
