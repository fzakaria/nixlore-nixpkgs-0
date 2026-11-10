From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smb1r: init at 1.1-stable
Date: Tue, 10 Nov 2026 17:44:47 +0000
Message-ID: <576597.rc4528392680@nixpkgs.nixlore.dev>
In-Reply-To: <576597.patch.4ab5eccb5b29@nixpkgs.nixlore.dev>
References: <576597@nixpkgs.nixlore.dev> <576597.patch.4ab5eccb5b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576597#discussion_r4528392680
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smb1r/package.nix b/pkgs/by-name/sm/smb1r/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "smb1r";
> +  version = "1.1-stable";
> +
> +  src = fetchFromGitHub {
> +    owner = "JHDev2006";
> +    repo = "Super-Mario-Bros.-Remastered-Public";
> +    rev = finalAttrs.version;

`tag` would work better here than `rev`
