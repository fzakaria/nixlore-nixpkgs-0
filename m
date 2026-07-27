From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 8.8.0 -> 8.8.1
Date: Mon, 27 Jul 2026 10:11:57 +0000
Message-ID: <546132.c5090052445@nixpkgs.nixlore.dev>
In-Reply-To: <546132@nixpkgs.nixlore.dev>
References: <546132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546132#issuecomment-5090052445
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [upstream diff](https://github.com/redis/redis/compare/8.8.0...8.8.1), the update doesn't change anything for us as we aren't shipping the RedisBloom module anyway right now. I'd just wait for the next release.
