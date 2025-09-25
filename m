From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irmago: init at 0.19.0
Date: Thu, 25 Sep 2025 08:02:28 +0000
Message-ID: <445965.c3332703164@nixpkgs.nixlore.dev>
In-Reply-To: <445965@nixpkgs.nixlore.dev>
References: <445965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445965#issuecomment-3332703164
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I am using checkFlags in the GO module to run the tests from the original repositories and was not sure if any additional tests are needed.

checkPhase is specifically for unit tests in the repo, you're fine

> * I also was not sure if I should update any release notes or not.

nop, they are only for major refactors of `existing` packages and for modules
