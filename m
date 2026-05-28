From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Thu, 28 May 2026 15:49:04 +0000
Message-ID: <525227.rc3319017486@nixpkgs.nixlore.dev>
In-Reply-To: <525227.patch.d6881f949403@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.patch.d6881f949403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3319017486
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meandmyshadow/package.nix b/pkgs/by-name/me/meandmyshadow/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Puzzle platform game where you cooperate with your shadow to reach exit";
> +    homepage = "https://sourceforge.net/projects/meandmyshadow/";
> +    downloadPage = "https://github.com/acmepjz/meandmyshadow";
> +    mainProgram = "meandmyshadow";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/acmepjz/meandmyshadow/blob/28392b7a770c12e3ac1dd6cdfc85b0a66b6a300b/src/FileDownload.h#L8-L9 (or any other file)
