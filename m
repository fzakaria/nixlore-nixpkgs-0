From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wahjam: init at 1.3.1-unstable-2023-05-30
Date: Sun, 10 May 2026 07:26:27 +0000
Message-ID: <515713.rc3214497559@nixpkgs.nixlore.dev>
In-Reply-To: <515713.patch.dc500a283afc@nixpkgs.nixlore.dev>
References: <515713@nixpkgs.nixlore.dev> <515713.patch.dc500a283afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515713#discussion_r3214497559
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahjam/package.nix b/pkgs/by-name/wa/wahjam/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Software for musicians to play together over the internet";
> +    mainProgram = "wahjam";
> +    homepage = "https://github.com/wahjam/wahjam";
> +    license = lib.licenses.gpl2;

`lib.licenses.gpl2` is deprecated. you should try and determine if its gpl2+ or gpl2 only. then use `lib.licenses.gpl2Plus` or `lib.licenses.gpl2Only` respectivly
