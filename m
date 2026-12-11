From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireman: init at 0.6.0
Date: Fri, 11 Dec 2026 02:55:13 +0000
Message-ID: <598363.rc4882456195@nixpkgs.nixlore.dev>
In-Reply-To: <598363.patch.36de48982387@nixpkgs.nixlore.dev>
References: <598363@nixpkgs.nixlore.dev> <598363.patch.36de48982387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598363#discussion_r4882456195
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211025513.EJ1xdX8DTQthGE3YqMKEyN_fSEC5uLxQpBb4JesR30Y@z>

> diff --git a/pkgs/by-name/wi/wireman/package.nix b/pkgs/by-name/wi/wireman/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "wireman";
> +  version = "0.6.0";
> +
> +  __structuredAttrs = true;

Add strict deps = true
