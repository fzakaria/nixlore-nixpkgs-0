From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 19:27:21 +0000
Message-ID: <454837.c3438764489@nixpkgs.nixlore.dev>
In-Reply-To: <454837@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#issuecomment-3438764489
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really need to look more into the nixpkgs toolchain changes. This PR came about by just trying to get the darn thing working again, but if we can actually swap over to the nixpkgs toolchain and still expose `ibtool` and have things work, that would be a lot better. At the moment I think my priority is "unbreak this package", but I'll experiment with the toolchain stuff as soon as I find the time. I already attempted to switch this over to xcbuild but there's some frustrating blockers there.
