From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 17:58:22 +0000
Message-ID: <564353.c6065932617@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#issuecomment-6065932617
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the httpx/httpx2 mix up was created because the openai dependencies were not synced properly and the types ended up causing the httpx2 dependency all over the place.

Could be. Openai migrated to httpx2 (which is a fork after development stopped on httpx, same API), see https://github.com/openai/openai-python/releases/tag/v3.0.0
