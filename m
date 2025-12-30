From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: move LDFLAGS into env for structuredAttrs
Date: Tue, 30 Dec 2025 21:39:02 +0000
Message-ID: <473918.rc2653941850@nixpkgs.nixlore.dev>
In-Reply-To: <473918.rc2648682976@nixpkgs.nixlore.dev>
References: <473918@nixpkgs.nixlore.dev> <473918.rc2648682976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473918#discussion_r2653941850
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -126,9 +131,6 @@ builder rec {
>    #  https://github.com/NixOS/nixpkgs/pull/160051#issuecomment-1046193028
>    ++ lib.optional (stdenv.hostPlatform.isDarwin) "--disable-lto";
>  
> -  # Fix build with gcc15

Good catch! Restored comment (and moved the other libgcc_s related comment closer again as well).
