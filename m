From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: normalize license metadata
Date: Wed, 27 May 2026 07:54:11 +0000
Message-ID: <523736.c4552577765@nixpkgs.nixlore.dev>
In-Reply-To: <523736@nixpkgs.nixlore.dev>
References: <523736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523736#issuecomment-4552577765
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > * `"MIT/X11"`
> > ```
> 
> This is probly `lib.licenses.x11` also known as the MIT X11 variant. Could also mean either Expat (what most refer to as just MIT) or X11 variant, so `lib.licenses.OR [ lib.licenses.mit lib.licenses.x11 ]`.

Looking at the project using this, most are just the expat variant so `lib.licenses.mit`.

> > ```
> > * `"LGPL"` - I guess this one is tricky, because we don't know which GPL version`
> > ```
> 
> not sure either about this one in some cases we just marked them as `lib.licenses.free` in other we picked the lowest known verion in the ecosystem and used the or later variant.

There seems to be one project under lgpl3 or later

> > ```
> > * `"BSD"` - ditto (which version?)
> > ```
> 
> In most cases people mean BSD3 when they just say BSD.

There seem to be 3 projects using BSD2 and one using BSD3.

> > ```
> > * `"MIT/X license"` - dual licensed, I guess. Perhaps we should pick one?
> > ```
> 
> Same as `"MIT/X11"` i would say.

1 project containing an expat license
