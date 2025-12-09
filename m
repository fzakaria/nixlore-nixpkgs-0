From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: fetch tags reproducibly and allow unstable version package to use `git describe`
Date: Tue, 09 Dec 2025 19:10:53 +0000
Message-ID: <466743.c3633863650@nixpkgs.nixlore.dev>
In-Reply-To: <466743@nixpkgs.nixlore.dev>
References: <466743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466743#issuecomment-3633863650
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ony I changed the new `fetchTags` interface to an attribute set that looks like
> 

Thank you. What about inferring those tags?  
And how auto-update scripts¹ will integrate with this?  

As I mentioned before they are not necessary in relation with package version as root source likely is. And thus they have to be hard-coded if they specified explicitly.

---

¹ From what I saw it seems that automatic updates focused on version and hash updates. See ["Automatic package updates" section in `README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates), ["Nixpkgs/Update Scripts" wiki](https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts), and [`nixpkgs-update` documentation](https://nix-community.github.io/nixpkgs-update/).
