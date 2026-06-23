From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: Fix cross building
Date: Tue, 23 Jun 2026 13:08:28 +0000
Message-ID: <534344.c4779528684@nixpkgs.nixlore.dev>
In-Reply-To: <534344@nixpkgs.nixlore.dev>
References: <534344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534344#issuecomment-4779528684
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather keep the va_copy check if native building, in case we're on a weird system that doesn't have C99 va_copy
