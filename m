From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome: 50.2 -> 50.3
Date: Thu, 06 Aug 2026 00:32:40 +0000
Message-ID: <543345.c5199018730@nixpkgs.nixlore.dev>
In-Reply-To: <543345@nixpkgs.nixlore.dev>
References: <543345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543345#issuecomment-5199018730
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the packages are fundamentally incompatible, we might as well drop the unsuffixed version similarly to how we do not have `gtk` package.

Having unsuffixed version follow a moving target will be annoying when bumping the library since it might cause an API breakage that may only be apparent at runtime if the dependent’s build system does not check the library version, as is still somewhat common with PyGObject and GJS based projects,
