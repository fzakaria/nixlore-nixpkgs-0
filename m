From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: remove broken perf patch from curl
Date: Wed, 24 Jun 2026 12:29:01 +0000
Message-ID: <534757.c4789286137@nixpkgs.nixlore.dev>
In-Reply-To: <534757@nixpkgs.nixlore.dev>
References: <534757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534757#issuecomment-4789286137
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not what I'm saying. I'm saying that removing the patch that fixes an issue could expose more subtle breakage because the original changes that are causing this were not reverted as well.

Proof being that we are already receiving reports of new issues with curl 8.20.0 which are independent from that patch.
