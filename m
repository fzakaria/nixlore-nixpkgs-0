From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mediawiki: handleTest -> runTest
Date: Sat, 24 Jan 2026 12:53:11 +0000
Message-ID: <479835.r3701535640@nixpkgs.nixlore.dev>
In-Reply-To: <479835@nixpkgs.nixlore.dev>
References: <479835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479835#pullrequestreview-3701535640
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixosTests.mediawiki` doesn't build, but it doesn't build on master either - seems that bit will be addressed by https://github.com/NixOS/nixpkgs/pull/481340.

Overall, with the changes from that other pull request (modulo a small caveat around [dbserver](https://github.com/NixOS/nixpkgs/pull/481340/changes#r2702661502)), the test passes.

Code changes are neat, extra point for that `lib.getExe` bit 😄

Reviewed-by: Patryk27 <Patryk27@users.noreply.github.com>
