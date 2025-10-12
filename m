From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:23:25 +0000
Message-ID: <451098.rc2423402400@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.98f024e65ecd@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.98f024e65ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423402400
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygettext/package.nix b/pkgs/by-name/ti/tinygettext/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ tinycmmc ];
> +  propagatedBuildInputs = [ libiconv ];
> +
> +  meta = {
> +    description = "A simple gettext replacement that works directly on .po files";
> +    maintainers = [ lib.maintainers.SchweGELBin ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.mit;

This is [actually](https://github.com/tinygettext/tinygettext/blob/master/LICENSE.md) [zlib](https://opensource.org/license/zlib)
