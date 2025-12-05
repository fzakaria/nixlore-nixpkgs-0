From: "tgulacsi" <tgulacsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: compile with SDL3
Date: Fri, 05 Dec 2025 06:08:05 +0000
Message-ID: <467919.rc2591525017@nixpkgs.nixlore.dev>
In-Reply-To: <467919.rc2590504935@nixpkgs.nixlore.dev>
References: <467919@nixpkgs.nixlore.dev> <467919.rc2590504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467919#discussion_r2591525017
X-GitHub-Login: tgulacsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
> @@ -1,4 +1,4 @@
> -{
> +with import <nixpkgs> { };  {

Thanks, sorry.
