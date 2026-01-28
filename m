From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Wed, 28 Jan 2026 12:16:19 +0000
Message-ID: <476203.rc2736372267@nixpkgs.nixlore.dev>
In-Reply-To: <476203@nixpkgs.nixlore.dev>
References: <476203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476203#discussion_r2736372267
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd/package.nix b/pkgs/by-name/op/opensmtpd/package.nix
> @@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./proc_path.diff # TODO: upstream to OpenSMTPD, see https://github.com/NixOS/nixpkgs/issues/54045
> +    ./libexec_path.diff

"special packaging choices" need to be documented in code comments, according to the contribution guidelines at https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#reviewing-contributions. A patch is such a case.

Please explain the problem and why the patch is needed to fix it in a comment.
