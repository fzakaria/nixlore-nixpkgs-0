From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbookkit: init at 3.0.2
Date: Tue, 01 Dec 2026 07:48:10 +0000
Message-ID: <595667.rc4750803352@nixpkgs.nixlore.dev>
In-Reply-To: <595667.rc4746041611@nixpkgs.nixlore.dev>
References: <595667@nixpkgs.nixlore.dev> <595667.rc4746041611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595667#discussion_r4750803352
X-GitHub-Login: pluiedev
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

There are separate changelogs for each plugin in the mdbookkit repo. I don't really know why the author did this, but I couldn't find a unified changelog anywhere
