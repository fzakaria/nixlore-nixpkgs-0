From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 14:06:55 +0000
Message-ID: <487045.rc2777592279@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2766015924@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2766015924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2777592279
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-32.nix b/pkgs/by-name/mi/millennium/millennium-32.nix
> @@ -0,0 +1,142 @@
> [...]
> +    description = "32-bit Millennium Library for interfacing with the 32-bit Steam frontend";
> +
> +    maintainers = with lib.maintainers; [
> +      trivaris
> +    ];
> +
> +    platforms = [
> +      "i686-linux"

Is this true?
