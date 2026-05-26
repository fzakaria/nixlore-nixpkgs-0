From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Tue, 26 May 2026 00:04:06 +0000
Message-ID: <514113.c4538241224@nixpkgs.nixlore.dev>
In-Reply-To: <514113@nixpkgs.nixlore.dev>
References: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113#issuecomment-4538241224
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we need to pay attention about the freeze and release blocker for 26.05? [#504935](https://github.com/NixOS/nixpkgs/issues/504935)

I doubt so. The freeze tries to prevent new breakages,but fixes are kind of the opposite of new ones. 

From the very beginning of the Release bug,

> We want to ensure that this release is as stable and reliable as possible and your contributions are crucial to achieving that goal. Here are the two upcoming dates in that context:
> - 2026-04-13 Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
> - 2026-04-27 Restrict all breaking changes


As far as I understand older releases can also get fixes and minor improvements past their release date, especially the most recent ones since people might still be depending on them. For instance, the [last commit for 24.11](https://github.com/NixOS/nixpkgs/tree/nixos-24.11) was 11 months ago. Newer commits seem restricted to package version bumps and back-ported fixes, my guess is that everything is fine as long as you can justify the need for a change, put the effort in, and prove you are not breaking existing setups based on the older release.
