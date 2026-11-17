From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clice: init at 1.0.0
Date: Tue, 17 Nov 2026 01:12:26 +0000
Message-ID: <589075.rc4593936540@nixpkgs.nixlore.dev>
In-Reply-To: <589075.rc4593312487@nixpkgs.nixlore.dev>
References: <589075@nixpkgs.nixlore.dev> <589075.rc4593312487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589075#discussion_r4593936540
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clice/package.nix b/pkgs/by-name/cl/clice/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  fetchurl,
> +  autoPatchelfHook,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +let
> +  pname = "clice";

~~I don't think that's how it works. iirc `pname` + `version` are needed to form the derivation `name`~~

~~unless I'm misunderstanding what you're suggesting?~~

Yeah I did misunderstand, I didn't realize this was a let statement :facepalm:
