From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmaster: 2.2.1 -> 2.2.3
Date: Mon, 07 Sep 2026 08:48:17 +0000
Message-ID: <559003.c5567942300@nixpkgs.nixlore.dev>
In-Reply-To: <559003@nixpkgs.nixlore.dev>
References: <559003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559003#issuecomment-5567942300
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Holding this as v2.2.3 is a pre-release upstream, with /releases/latest still on 2.2.1. The tag has already moved once (published 08-14, now pointing at beafc82 from 08-21) so a further patch would reuse the same tag and break our pinned hash. I'll take this once it's stable as I had problems with Portmasters pre release getting moved which breaks the pinned hash.
