From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Sun, 14 Dec 2025 17:33:05 +0000
Message-ID: <470593.rc2617350000@nixpkgs.nixlore.dev>
In-Reply-To: <470593.patch.6420de020424@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.patch.6420de020424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2617350000
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/git-credential.nix b/pkgs/tools/security/gopass/git-credential.nix
> @@ -1,19 +1,19 @@
> [...]
>    pname = "git-credential-gopass";
>    version = "1.16.1";
>  
>    src = fetchFromGitHub {
>      owner = "gopasspw";
>      repo = "git-credential-gopass";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

While at it, I'd use here `tag`.
