From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: support __structuredAttrs = true
Date: Thu, 23 Apr 2026 22:40:53 +0000
Message-ID: <512134.c4308766959@nixpkgs.nixlore.dev>
In-Reply-To: <512134@nixpkgs.nixlore.dev>
References: <512134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512134#issuecomment-4308766959
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually new packages _must_ opt-in, or nixpkgs-vet complains, see [NPV-166](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166).

True, I wasn't sure if it was `__structuredAttrs` or `strictDeps`.
