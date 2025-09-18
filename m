From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knot-dns: 3.4.8 -> 3.5.0
Date: Thu, 18 Sep 2025 11:41:54 +0000
Message-ID: <444006.c3307000225@nixpkgs.nixlore.dev>
In-Reply-To: <444006@nixpkgs.nixlore.dev>
References: <444006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444006#issuecomment-3307000225
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:
 - license changed (GPL: 3+ -> 2+)
 - NixOS 25.05 would better stay on 3.4 which is supported upstream for another year
 - `knot-resolver` was compatible already
 - the new redis parts are quite a special use case, I think, so I haven't packaged those so far
