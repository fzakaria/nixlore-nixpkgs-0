From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lue: 0.4.0 -> 0.5.0
Date: Sun, 16 Aug 2026 01:25:15 +0000
Message-ID: <552602.rc3790673323@nixpkgs.nixlore.dev>
In-Reply-To: <552602.patch.f02564d0ac85@nixpkgs.nixlore.dev>
References: <552602@nixpkgs.nixlore.dev> <552602.patch.f02564d0ac85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552602#discussion_r3790673323
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lue/package.nix b/pkgs/by-name/lu/lue/package.nix
> @@ -45,8 +44,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>  
>    makeWrapperArgs = [ "--prefix PATH :${lib.makeBinPath [ ffmpeg ]}" ];
>  
> -  passthru.updateScript = nix-update-script { };

How could it be a cleanup? Update scripts cant detect repo GitHub URL change cause its still valid
