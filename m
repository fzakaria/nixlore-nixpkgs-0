From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: do not conditionalize on console.
Date: Fri, 26 Jun 2026 18:36:56 +0000
Message-ID: <480686.c4812401666@nixpkgs.nixlore.dev>
In-Reply-To: <480686@nixpkgs.nixlore.dev>
References: <480686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480686#issuecomment-4812401666
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fine in terms of not doing extra work at runtime, but this change is bringing a bunch of things in to my container images through getty's closure that I'd previously managed to extirpate (specifically, util-linux and all of its friends).
