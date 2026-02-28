From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: fix eval in cross
Date: Sat, 28 Feb 2026 20:50:49 +0000
Message-ID: <494236.rc2867876287@nixpkgs.nixlore.dev>
In-Reply-To: <494236.rc2867873919@nixpkgs.nixlore.dev>
References: <494236@nixpkgs.nixlore.dev> <494236.rc2867873919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494236#discussion_r2867876287
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wk/wkhtmltopdf/package.nix b/pkgs/by-name/wk/wkhtmltopdf/package.nix
> @@ -94,6 +94,7 @@ in
>  stdenv.mkDerivation (
>    {
>      pname = "wkhtmltopdf";
> +    version = "none";

Because it's not actually either of those versions.  It doesn't even have `src` outside of darwin/linux.
