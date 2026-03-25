From: "crueter" <crueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eden: 0.1.1 -> 0.2.0
Date: Wed, 25 Mar 2026 00:16:18 +0000
Message-ID: <501957.rc2985037914@nixpkgs.nixlore.dev>
In-Reply-To: <501957.patch.cfcb985d5264@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev> <501957.patch.cfcb985d5264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957#discussion_r2985037914
X-GitHub-Login: crueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eden/nx_tzdb.nix b/pkgs/by-name/ed/eden/nx_tzdb.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tzdb_to_nx";
> +  version = "120226";
> +
> +  src = fetchFromGitea {
> +    domain = "git.crueter.xyz";
> +    owner = "misc";
> +    repo = "tzdb_to_nx";

Change this to the repository hosted on our server, per https://git.eden-emu.dev/eden-emu/eden/pulls/3766/files. My server is getting hammered lately, and I'd prefer to minimize this problem in the future.
