From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: move postgresql tests to passthru
Date: Fri, 19 Jun 2026 14:13:58 +0000
Message-ID: <531328.r4533470556@nixpkgs.nixlore.dev>
In-Reply-To: <531328@nixpkgs.nixlore.dev>
References: <531328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531328#pullrequestreview-4533470556
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if I'm rehashing something we've already talked about, but doesn't it make sense to also run these tests in Hydra? I think this isn't happening because IIRC n-e-j stops recursing once it encounters a drv.

(EDIT: if we actually had this topic before, please just link it, I'm failing to find it right now, but I can re-read the discussion myself then :D )
