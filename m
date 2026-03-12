From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triangle: init at 1.6
Date: Thu, 12 Mar 2026 13:22:40 +0000
Message-ID: <497588.r3936061171@nixpkgs.nixlore.dev>
In-Reply-To: <497588@nixpkgs.nixlore.dev>
References: <497588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497588#pullrequestreview-3936061171
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just a few minor nits.

In general however, I am not entirely convinced packaging triangle as a separate package is worth it. Most projects that use triangle that I know of simply embed the source files into their own sources. An unrelated library that I packaged (Geogram) does this and I simply disabled triangle in that case as it was an optional dependency (mostly to work around the licensing hassle)- but even if I enabled Triangle, I think I would simply rely on the embedded version. Have you considered going a similar route for femoctave, if that's possible with their build system?
