From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankacoder: migrate to finalAttrs, use installFonts
Date: Thu, 04 Jun 2026 21:25:35 +0000
Message-ID: <528044.r4431578054@nixpkgs.nixlore.dev>
In-Reply-To: <528044@nixpkgs.nixlore.dev>
References: <528044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528044#pullrequestreview-4431578054
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Maybe also add `strictDeps = true` and `__structuredAttrs = true` while we're here?
Though that would cause rebuilds.
Up to you

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
