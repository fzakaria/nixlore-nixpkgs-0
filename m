From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: Add runtime dependencies
Date: Wed, 27 May 2026 07:40:28 +0000
Message-ID: <524707.r4370395220@nixpkgs.nixlore.dev>
In-Reply-To: <524707@nixpkgs.nixlore.dev>
References: <524707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524707#pullrequestreview-4370395220
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is by design, you are expected to bring the desired binaries yourself. We cannot support every ecosystem out of the box.
If you're using the NixOS module, [services.renovate.runtimePackages](https://search.nixos.org/options?channel=26.05&query=services.renovate#show=option%253Aservices.renovate.runtimePackages) exists for that.
