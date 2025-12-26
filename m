From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: move LDFLAGS into env for structuredAttrs
Date: Fri, 26 Dec 2025 21:26:09 +0000
Message-ID: <473918.rc2648682976@nixpkgs.nixlore.dev>
In-Reply-To: <473918.patch.e6865860d145@nixpkgs.nixlore.dev>
References: <473918@nixpkgs.nixlore.dev> <473918.patch.e6865860d145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473918#discussion_r2648682976
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -126,9 +131,6 @@ builder rec {
>    #  https://github.com/NixOS/nixpkgs/pull/160051#issuecomment-1046193028
>    ++ lib.optional (stdenv.hostPlatform.isDarwin) "--disable-lto";
>  
> -  # Fix build with gcc15

you lost this comment line, otherwise lgtm
