From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.*: fix build with Darwin sandbox enabled
Date: Wed, 11 Mar 2026 14:20:51 +0000
Message-ID: <493203.r3929966927@nixpkgs.nixlore.dev>
In-Reply-To: <493203@nixpkgs.nixlore.dev>
References: <493203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493203#pullrequestreview-3929966927
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to change all of these (and the existing ones, too) to use `overrideCabal` instead of `overrideAttrs` with #497113 in mind?
