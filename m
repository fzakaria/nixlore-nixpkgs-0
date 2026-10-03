From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2026-08-18
Date: Sat, 03 Oct 2026 21:32:33 +0000
Message-ID: <554025.c5973690896@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025#issuecomment-5973690896
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple issues I found from the latest run:
scikit-learn migration to finalAttrs broke eval, because of changelog typos. #569969
Cython 3.3.0 broke aiohttp #569967
