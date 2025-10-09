From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ice-ssb: init at 6.0.8
Date: Thu, 09 Oct 2025 18:53:48 +0000
Message-ID: <450392.rc2417693250@nixpkgs.nixlore.dev>
In-Reply-To: <450392@nixpkgs.nixlore.dev>
References: <450392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450392#discussion_r2417693250
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
> @@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
>  
>    cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")

rebase onto master or remove this commit, it doesn't belong here
