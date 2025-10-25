From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.parse: Default glibc ppc64 to ELFv1 ABI
Date: Sat, 25 Oct 2025 10:32:33 +0000
Message-ID: <451088.c3446544398@nixpkgs.nixlore.dev>
In-Reply-To: <451088@nixpkgs.nixlore.dev>
References: <451088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451088#issuecomment-3446544398
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like this was changed by someone with an ELFv2 system but I don't know the history that well anymore.

For reference, the defaulting to ELFv2 was added in https://github.com/NixOS/nixpkgs/pull/182807. amjoseph was planning on touching those lines up abit more, but then he left.

I don't *think* there was ever anyone actually running a full NixOS system on ppc64 with glibc ELFv2, and if anyone did, then I never got in touch with them when I worked on bootstrapping and patching stuff in Nixpkgs for ppc64. This was mainly a decision based on "Gentoo, Void & FreeBSD are working on switching to this, so join them in spirit by changing our parsing default". Gentoo abandoned the switch and still defaults to ELFv1, and the Void-ppc project is dead AFAICT.
