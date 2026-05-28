From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Thu, 28 May 2026 15:48:03 +0000
Message-ID: <525227.rc3319011554@nixpkgs.nixlore.dev>
In-Reply-To: <525227.patch.d6881f949403@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.patch.d6881f949403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3319011554
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meandmyshadow/package.nix b/pkgs/by-name/me/meandmyshadow/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    wrapProgram $out/bin/meandmyshadow \
> +      --set SDL_VIDEODRIVER x11
> +  '';
> +
> +  meta = {
> +    description = "Puzzle platform game where you cooperate with your shadow to reach exit";
> +    homepage = "https://sourceforge.net/projects/meandmyshadow/";
> +    downloadPage = "https://github.com/acmepjz/meandmyshadow";

this is not _the_ SourceForge project, it's a fork of it
```suggestion
    homepage = "https://github.com/acmepjz/meandmyshadow";
```
