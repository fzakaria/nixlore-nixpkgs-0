From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subtitleedit: re-add at 5.2.0
Date: Sun, 18 Oct 2026 11:55:56 +0000
Message-ID: <568903.rc4306918594@nixpkgs.nixlore.dev>
In-Reply-To: <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev> <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903#discussion_r4306918594
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtitleedit/package.nix b/pkgs/by-name/su/subtitleedit/package.nix
> @@ -36,51 +34,42 @@ buildDotnetModule (finalAttrs: {
> [...]
> -    platforms = lib.platforms.all;
> -    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> -    maintainers = [ ];
> +    description = "Free, open-source editor for video subtitles";
> +    homepage = "https://subtitleedit.github.io/subtitleedit/";
> +    license = lib.licenses.mit;
> +    platforms = finalAttrs.dotnet-runtime.meta.platforms;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

why binaryNativeCode?
