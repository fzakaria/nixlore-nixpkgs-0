From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydrus: no module named "pillow_jxl"
Date: Thu, 08 Jan 2026 20:14:35 +0000
Message-ID: <477403.c3725589118@nixpkgs.nixlore.dev>
In-Reply-To: <477403@nixpkgs.nixlore.dev>
References: <477403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477403#issuecomment-3725589118
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This maintainer line should also be fixed:
> > [nixpkgs/pkgs/by-name/hy/hydrus/package.nix](https://github.com/NixOS/nixpkgs/blob/1432953962933c95182812923d3e8a4a19c442d5/pkgs/by-name/hy/hydrus/package.nix#L166)
> > Line 166 in [1432953](/NixOS/nixpkgs/commit/1432953962933c95182812923d3e8a4a19c442d5)
> > dandellion
> > The actual GitHub username is D4ndellion, see the original commit that added it: [2a8936a](https://github.com/NixOS/nixpkgs/commit/2a8936a081666a032f35717cb273b41d84f43ed1)
> 
> The line in the maintainers field is not actually the github name, its just a key into the `lib.maintainers` attrset which then points to right github handles, sometimes it even points to grous/teams! You can get an easily copiable line on [NixOS Search](https://search.nixos.org/packages?channel=25.11&show=hydrus&query=hydrus)
> 
> I'll take another look at the PR mentioned above soon!

Huh, I didn't know that! Thanks for letting me know.
