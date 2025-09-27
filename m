From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sssd: 2.9.7 -> 2.11.1
Date: Sat, 27 Sep 2025 07:15:30 +0000
Message-ID: <443366.c3341333390@nixpkgs.nixlore.dev>
In-Reply-To: <443366@nixpkgs.nixlore.dev>
References: <443366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443366#issuecomment-3341333390
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @JohnRTitor , did you check if the tests were passing before merging this PR? After this, nixosTests.sssd and nixosTests.sssd-ldap are failing. It should have shown up in CI, as they are added as passthru tests in the package.
