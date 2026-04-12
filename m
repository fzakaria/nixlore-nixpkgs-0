From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ao3downloader: 2026.2.0 -> 2026.4.2, fix build
Date: Sun, 12 Apr 2026 21:51:50 +0000
Message-ID: <508916.rc3070223402@nixpkgs.nixlore.dev>
In-Reply-To: <508916.patch.034c50c55052@nixpkgs.nixlore.dev>
References: <508916@nixpkgs.nixlore.dev> <508916.patch.034c50c55052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508916#discussion_r3070223402
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
> @@ -1,33 +1,34 @@
> [...]
> -  dependencies = with python312Packages; [
> +  dependencies = with python313Packages; [
>      beautifulsoup4
>      mobi
>      pdfquery
>      requests
>      six
> +    standard-imghdr

(FYI, this is unnecessary)
