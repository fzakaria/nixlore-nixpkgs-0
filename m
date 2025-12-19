From: "Shiphan" <Shiphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontc: 0.3.0 -> 0.3.2
Date: Fri, 19 Dec 2025 15:23:25 +0000
Message-ID: <458826.rc2635439648@nixpkgs.nixlore.dev>
In-Reply-To: <458826.rc2583432848@nixpkgs.nixlore.dev>
References: <458826@nixpkgs.nixlore.dev> <458826.rc2583432848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458826#discussion_r2635439648
X-GitHub-Login: Shiphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fontc/Cargo.lock b/pkgs/by-name/fo/fontc/Cargo.lock
> @@ -19,19 +10,13 @@ checksum = "320119579fcad9c21884f5c4861d16174d0e06250625266f50fe6898340abefa"
>  
>  [[package]]
>  name = "aho-corasick"
> -version = "1.1.3"
> +version = "1.1.4"

I didn't know the `fetchCrate` before! The update that switch to `fetchCrate` and remove `Cargo.lock` is ready, will open a new pr after this gets merged.
