From: "bbalp" <bbalp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.16.6 -> 1.16.7
Date: Fri, 21 Aug 2026 08:22:41 +0000
Message-ID: <552987.c5367344776@nixpkgs.nixlore.dev>
In-Reply-To: <552987@nixpkgs.nixlore.dev>
References: <552987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552987#issuecomment-5367344776
X-GitHub-Login: bbalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not at all my reading of the situation.

The link I provided [GHSA-8688-9x26-hhxj](https://github.com/flatpak/flatpak/security/advisories/GHSA-8688-9x26-hhxj) says:

> Affected versions <= 1.18.0
> For LTS operating system distributions, backports of these changes are available in the flatpak-1.16.x branch.

And what Debian did:

https://tracker.debian.org/news/1785629/accepted-flatpak-1166-1deb13u2-source-into-stable-security/

> d/p/GHSA-8688-9x26-hhxj/*.patch:
> Fix a sandbox escape involving directories inside ~/.var/app/APP_ID.
> A malicious or compromised Flatpak app could write to arbitrary files
> outside its sandbox.

Reminder, Debian stable won't bump a patch number, they keep the version frozen in stable and patches on top of it: "1\~deb13u2" tracks the patch version in "1.16.6-1\~deb13u2"

You can also have a look at the dates https://tracker.debian.org/pkg/flatpak
