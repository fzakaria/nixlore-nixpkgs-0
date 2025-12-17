From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: 1.6.2 -> 1.6.4
Date: Wed, 17 Dec 2025 18:07:22 +0000
Message-ID: <471269.c3666554666@nixpkgs.nixlore.dev>
In-Reply-To: <471269@nixpkgs.nixlore.dev>
References: <471269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471269#issuecomment-3666554666
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have to pass `libvkbasalt.so` to enable some functionality?

That and I guess a patch. Pascal might have a way to [load libraries](https://www.freepascal.org/docs-html/rtl/dynlibs/loadlibrary.html) too. That would be preferable to avoid having a bunch of extra patches like before on different binary paths.
