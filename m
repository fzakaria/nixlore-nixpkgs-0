From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: move override into package.nix
Date: Mon, 02 Feb 2026 10:39:18 +0000
Message-ID: <485693.rc2753687563@nixpkgs.nixlore.dev>
In-Reply-To: <485693.rc2752206306@nixpkgs.nixlore.dev>
References: <485693@nixpkgs.nixlore.dev> <485693.rc2752206306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485693#discussion_r2753687563
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
> @@ -31,7 +31,8 @@
>    libid3tag,
>    libopus,
>    libuuid,
> -  ffmpeg,
> +  ffmpeg_7,
> +  ffmpeg' ? ffmpeg_7,

Done
