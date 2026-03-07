From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hipblaslt.src: compress yaml in postFetch to meet output limit
Date: Sat, 07 Mar 2026 16:07:38 +0000
Message-ID: <497589.r3909013790@nixpkgs.nixlore.dev>
In-Reply-To: <497589@nixpkgs.nixlore.dev>
References: <497589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497589#pullrequestreview-3909013790
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I think we should merge it ASAP since this issue looks like a channel blocker: Firefox indirectly depends on this for some reason.

Also, huge thanks to you @LunNova for keeping ROCm working in Nixpkgs!

Reviewed-by: azahi <azahi@users.noreply.github.com>
