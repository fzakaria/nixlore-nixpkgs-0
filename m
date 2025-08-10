From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: update to qt6, make qt optional
Date: Sun, 10 Aug 2025 02:31:56 +0000
Message-ID: <432411.c3172312917@nixpkgs.nixlore.dev>
In-Reply-To: <432411@nixpkgs.nixlore.dev>
References: <432411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432411#issuecomment-3172312917
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@normalcea

> **suggestion**: whitespacing and logical separation of arguments
> 
> This is just up to your preference, but I personally don't see the reason to add a whitespace between the other arguments and the Qt components/custom logic. The reason being that it then becomes arbitrary in what is separated by whitespace and what isn't and derivation code should always be as uniform as possible.

Fixed

> **question**: `kdePackages` usage
> 
> I'm not an authority on Qt packaging, but why is `kdePackages` used here and not simply just `qt6` I didn't notice a difference on my end (I'm using GNOME so all old qt stuff gets funneled into xwayland anyway).

I used `kdePackages` mostly as a habit since it's a complete set that includes `qt6Packages` (which in turn then includes `qt6`). But since `qt6` is more minimal I do agree it should be used instead.

Also added `fex-qt5` as a Qt5 version e.g. for Plasma 5 users.
