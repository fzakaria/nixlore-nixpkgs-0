From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: enable MinGW build
Date: Fri, 09 Jan 2026 11:21:08 +0000
Message-ID: <476342.c3728501369@nixpkgs.nixlore.dev>
In-Reply-To: <476342@nixpkgs.nixlore.dev>
References: <476342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476342#issuecomment-3728501369
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a huge rebuild, but... it's probably pointless to trigger it, as I see you'll need to wait for other components to go through `staging` anyway.  I originally wanted to reduce the builds (by tweaking a condition to return `null`), but I'm not allowed to push to your branch, and directly merging to nixpkgs master also isn't allowed, so it would get complicated.
