From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gelly: 1.10.0 -> 1.11.0
Date: Fri, 28 Aug 2026 09:22:50 +0000
Message-ID: <557319.r5049745958@nixpkgs.nixlore.dev>
In-Reply-To: <557319@nixpkgs.nixlore.dev>
References: <557319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557319#pullrequestreview-5049745958
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah, doesn't build because it now needs `rustc 1.96.0` due to the `kstring` dependency.
