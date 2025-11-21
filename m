From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:47:11 +0000
Message-ID: <442910.c3563098471@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#issuecomment-3563098471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why the eval is failing in CI, locally it's fine. Is this because of the IFD for catching missing hashes? I think I can remove it at this point, because the generate script will do everything correctly and the throws were only there to catch human mistakes.

Yep, sounds plausible to me.
