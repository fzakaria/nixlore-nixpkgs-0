From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sonarr: conditionally provision required directories with StateDirectory
Date: Tue, 13 Jan 2026 21:04:36 +0000
Message-ID: <479148.c3746572317@nixpkgs.nixlore.dev>
In-Reply-To: <479148@nixpkgs.nixlore.dev>
References: <479148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479148#issuecomment-3746572317
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are a few reasons why `tmpfiles` isn't the best solution we can use here... i outlined a few of them way back in #178154

i like to think nixos has come a long way in the last 7 years since that commit you referenced @Stunkymonkey, so these days i'm more of conditionally setting `StateDirectory` as i did in that `prosody` PR

what do y'all think about that approach instead?
