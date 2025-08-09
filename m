From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sat, 09 Aug 2025 04:51:27 +0000
Message-ID: <432035.rc2264507792@nixpkgs.nixlore.dev>
In-Reply-To: <432035.rc2264288256@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.rc2264288256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2264507792
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-agent/package.nix b/pkgs/by-name/cu/cursor-agent/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = "cursor-agent";
> +  inherit version;
> +
> +  src = sources.${hostPlatform.system};
> +
> +  nativeBuildInputs = lib.optionals hostPlatform.isLinux [ autoPatchelfHook ];

Thanks for your suggestion!
I made https://github.com/NixOS/nixpkgs/pull/432035/commits/40f68c14bed852c7c4fc839e07c0ca603242d321, and tested it builds and works well in my linux x64 container instance. 👍
