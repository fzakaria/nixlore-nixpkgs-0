From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libsoup_2_4: drop
Date: Mon, 08 Jun 2026 13:34:55 +0000
Message-ID: <529295.c4649519091@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295#issuecomment-4649519091
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * `citrix_workspace{,_25_08_10,_26_01_0}`: this is, again, a wrapped binary with unclear dependencies. libsoup 2.4 seems to be hard-required though, as auto-patchelf shouts if it's not provided. we are unsure, however, of what the impacts would be if this were to be forcibly removed. from what we can tell, this does not appear to be in any other distros either, so we can't take inspiration from anywhere else. this one seems the most unfortunate, as it appears to have both an active upstream and active interest within nixpkgs (there have been recent prs with fixes and such). we're not really sure what to do about this one. we've opted to mark it broken, but we would very much appreciate other thoughts.
> 
> It looks like citrix is finally going to update these dependencies in the next release, see preview for 26_04 at [docs.citrix.com/en-us/citrix-workspace-app-for-linux/ear#system-requirements-and-compatibility](https://docs.citrix.com/en-us/citrix-workspace-app-for-linux/ear#system-requirements-and-compatibility):
> 
> > The GCC 11 package line uses updated dependency tracks such as webkit2gtk-4.1 and libsoup-3.0.
> 
> cc @khaneliman

Thanks for the heads up, I use this for work still, so I'll take a look at this.
