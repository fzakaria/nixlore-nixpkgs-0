From: "AWildLeon" <AWildLeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 14.0.0 -> 14.2.0
Date: Sat, 22 Nov 2025 16:55:47 +0000
Message-ID: <463999.rc2553244637@nixpkgs.nixlore.dev>
In-Reply-To: <463999.rc2553171174@nixpkgs.nixlore.dev>
References: <463999@nixpkgs.nixlore.dev> <463999.rc2553171174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463999#discussion_r2553244637
X-GitHub-Login: AWildLeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
> @@ -7,13 +7,13 @@
>  }:
>  buildDotnetModule rec {
>    pname = "technitium-dns-server-library";
> -  version = "dns-server-v14.0.0";
> +  version = "dns-server-v14.2.0";

I’d like to keep this PR on its scope. This is just a version bump. My infrastructure depends on the new release, so I updated it. There’s already a PR to re-merge the packages (see #365428), so any broader structural or style discussions really belong there.

If there are concerns about the tag/version format, that should go into an issue and be directed at the actual maintainer (@fabianrig). I’m not maintaining this package; I simply updated the existing version reference.

The update bot handles this tag format fine; I was just quicker this time. What actually causes trouble for the bot is the current split between the two packages.

I can also just keep this bump in my own flake. I don’t depend on this PR being merged. I opened it because I assumed upstreaming the update would be useful for others, not because I’m looking to take ownership of this package.
