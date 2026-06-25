From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curlMinimal: 8.20.0 -> 8.21.0
Date: Thu, 25 Jun 2026 01:19:52 +0000
Message-ID: <534906.c4794994652@nixpkgs.nixlore.dev>
In-Reply-To: <534906@nixpkgs.nixlore.dev>
References: <534906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534906#issuecomment-4794994652
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, the checkPhase of lix freezes with this curl version. I will add a patch that reverts https://github.com/curl/curl/commit/2a2104f3cff44bb28bb570a093be52bbeeed8f23
