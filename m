From: "GitanElyon" <GitanElyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qst: init at 0.10.0
Date: Thu, 02 Jul 2026 17:10:02 +0000
Message-ID: <537663.rc3514882765@nixpkgs.nixlore.dev>
In-Reply-To: <537663.rc3510884510@nixpkgs.nixlore.dev>
References: <537663@nixpkgs.nixlore.dev> <537663.rc3510884510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537663#discussion_r3514882765
X-GitHub-Login: GitanElyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qst/package.nix b/pkgs/by-name/qs/qst/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "qst";
> +  version = "0.10.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchCrate {

I would be fine with that. Thanks for letting me know.
