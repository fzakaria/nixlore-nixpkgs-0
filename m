From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websocat: 1.14.0 -> 1.14.1, adopt
Date: Tue, 14 Apr 2026 10:04:18 +0000
Message-ID: <504808.c4243038036@nixpkgs.nixlore.dev>
In-Reply-To: <504808@nixpkgs.nixlore.dev>
References: <504808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504808#issuecomment-4243038036
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing tests on darwin can probably be resolved by setting `__darwinAllowLocalNetworking = true;` and allowing darwin to have local network communication.
