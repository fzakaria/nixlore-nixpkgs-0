From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: fix eval with noUserModules
Date: Thu, 11 Jun 2026 20:06:30 +0000
Message-ID: <518544.c4684501530@nixpkgs.nixlore.dev>
In-Reply-To: <518544@nixpkgs.nixlore.dev>
References: <518544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518544#issuecomment-4684501530
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken `nixosTests.nixos-rebuild-target-host`. I am not sure why, but it is concerning. Noticed while investigating semi-related polkit stuff and wondering why this exploded.
