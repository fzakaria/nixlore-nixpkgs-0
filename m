From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-ep: add missing ninja build-system
Date: Wed, 10 Jun 2026 15:23:44 +0000
Message-ID: <530347.c4671774683@nixpkgs.nixlore.dev>
In-Reply-To: <530347@nixpkgs.nixlore.dev>
References: <530347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530347#issuecomment-4671774683
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whats up with the rebuild count?

`deep-ep` only works when `cudaSupport` is enabled. So it's not picked up by the vanilla evaluation.
