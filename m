From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: 1.7.0 -> 2.5.2
Date: Sun, 19 Apr 2026 18:58:57 +0000
Message-ID: <503260.rc3107341621@nixpkgs.nixlore.dev>
In-Reply-To: <503260.rc3107017066@nixpkgs.nixlore.dev>
References: <503260@nixpkgs.nixlore.dev> <503260.rc3107017066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503260#discussion_r3107341621
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
> @@ -1,106 +1,165 @@
> [...]
> -    }
> -  );
> +  version = "2.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "meganz";
> +    repo = "MEGAcmd";
> +    tag = "${finalAttrs.version}_Linux";

Maybe we should not, but I do not see the downside of using the Linux tag given how the upstream is tagging the releases. I will add a comment here to reduce confusion.
