From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of packages maintained by me
Date: Mon, 11 Aug 2025 10:30:13 +0000
Message-ID: <432634.c3174131608@nixpkgs.nixlore.dev>
In-Reply-To: <432634@nixpkgs.nixlore.dev>
References: <432634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432634#issuecomment-3174131608
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think giving the patch a name will give better output on the build failure (?), which would be especially relevant for an override with *multiple patches*. Even the automated script can't tell you *which* patch should be removed, right?
