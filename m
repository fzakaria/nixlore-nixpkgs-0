From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix misnamed "tier1TargetPlatforms"
Date: Sun, 31 Aug 2025 16:15:58 +0000
Message-ID: <438589.c3240249805@nixpkgs.nixlore.dev>
In-Reply-To: <438589@nixpkgs.nixlore.dev>
References: <438589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438589#issuecomment-3240249805
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `hostPlatforms` suggests that _this binary_ runs on all those platforms, whereas `targetPlatformsWithHostTools` doesn't risk that confusion.
