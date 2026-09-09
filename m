From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appthreat-vulnerability-db: 6.7.2 -> 7.0.0
Date: Wed, 09 Sep 2026 10:59:13 +0000
Message-ID: <557430.c5600738038@nixpkgs.nixlore.dev>
In-Reply-To: <557430@nixpkgs.nixlore.dev>
References: <557430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557430#issuecomment-5600738038
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems 7.0.1 released. Also, there is a duplicate r-ryantm update at https://github.com/NixOS/nixpkgs/pull/556786. `ds-analysis-lib` seems to fail due to version check, might it make sense to relax its expected `vdb` version or does it actually need the 6.x vdb version and stays broken until it gets an update?
