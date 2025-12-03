From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkBinaryArchHook: init
Date: Wed, 03 Dec 2025 02:57:24 +0000
Message-ID: <467183.c3604830604@nixpkgs.nixlore.dev>
In-Reply-To: <467183@nixpkgs.nixlore.dev>
References: <467183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467183#issuecomment-3604830604
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> shouldn't this be the default for every relevant build

Yes, I think so. But I would prefer to get the hook into nixpkgs first, then enable it by default later. I don't want to be blocked by a mass rebuild, or having to fixup all packages which the hook might break.
