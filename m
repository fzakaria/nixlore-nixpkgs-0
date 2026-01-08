From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: fix build with GCC 15 and C++20
Date: Thu, 08 Jan 2026 00:43:14 +0000
Message-ID: <477756.c3721427766@nixpkgs.nixlore.dev>
In-Reply-To: <477756@nixpkgs.nixlore.dev>
References: <477756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477756#issuecomment-3721427766
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lemon-graph` doesn't appear to be broken:

Ah, yes, it's more complicated than that; while trying to get Librelane into Nix, I had to update OpenROAD:
https://github.com/NixOS/nixpkgs/pull/477789/changes
This fails among other things because of lemon-graph.

> If these are just warnings, I think we can probably ignore them for now since they don't appear to be breaking the build.

I fixed everything upstream in the OpenROAD fork:
https://github.com/The-OpenROAD-Project/lemon-graph/pull/4

I also contacted the author of Lemon at lemon.cs.elte.hu, you may have received the email.
Hopefully he can incorporate the changes, or if development is abandoned we can switch to the OpenROAD fork.

Thanks anyway,
g
