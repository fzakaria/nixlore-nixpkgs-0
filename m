From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbookkit: init at 3.0.2
Date: Mon, 30 Nov 2026 21:54:58 +0000
Message-ID: <595667.rc4746041611@nixpkgs.nixlore.dev>
In-Reply-To: <595667.patch.8550bc2c3532@nixpkgs.nixlore.dev>
References: <595667@nixpkgs.nixlore.dev> <595667.patch.8550bc2c3532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595667#discussion_r4746041611
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbookkit/package.nix b/pkgs/by-name/md/mdbookkit/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  # Tests either require git or internet access
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Quality-of-life plugins for mdBook projects";
> +    homepage = "https://docs.tonywu.dev/mdbookkit/";
> +    changelog = [
> +      "https://docs.tonywu.dev/mdbookkit/rustdoc-links/CHANGELOG"

Why are there two changelogs
