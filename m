From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.10.3 -> 2.11.1
Date: Thu, 29 Oct 2026 14:10:38 +0000
Message-ID: <580475.c6498971157@nixpkgs.nixlore.dev>
In-Reply-To: <580475@nixpkgs.nixlore.dev>
References: <580475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580475#issuecomment-6498971157
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a BC with the removal of source-fallback, so technically I should wait until branch-off for the new version, but this release also fixes CVE's. I don't really know the best course of action.

AFAIK, security updates justify breaking changes even when backporting to the release branch.

That said, inputs from the release managers and people who are familiar with this package will help.
