From: "NullString1" <NullString1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Init p-stream-desktop at 1.2.3
Date: Thu, 05 Mar 2026 09:08:59 +0000
Message-ID: <495539.rc2888667949@nixpkgs.nixlore.dev>
In-Reply-To: <495539.rc2872290408@nixpkgs.nixlore.dev>
References: <495539@nixpkgs.nixlore.dev> <495539.rc2872290408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495539#discussion_r2888667949
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p-/p-stream-desktop/package.nix b/pkgs/by-name/p-/p-stream-desktop/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "p-stream-desktop";
> +  version = "1.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "p-stream";
> +    repo = "p-stream-desktop";
> +    rev = "${finalAttrs.version}";

Not sure why it disappeared but I've set it back to tag
