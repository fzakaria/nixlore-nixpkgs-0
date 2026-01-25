From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: init
Date: Sun, 25 Jan 2026 01:15:01 +0000
Message-ID: <470088.rc2724753433@nixpkgs.nixlore.dev>
In-Reply-To: <470088.patch.bd388e2d4968@nixpkgs.nixlore.dev>
References: <470088@nixpkgs.nixlore.dev> <470088.patch.bd388e2d4968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470088#discussion_r2724753433
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -681,6 +681,8 @@ with pkgs;
>  
>    fetchgx = callPackage ../build-support/fetchgx { };
>  
> +  fetchItchIo = callPackage ../build-support/fetchitchio { };

Optional: You can put this in by-name tbh
