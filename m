From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: fix atomic checks on loongarch64-linux
Date: Mon, 07 Sep 2026 17:07:26 +0000
Message-ID: <560952.c5573774446@nixpkgs.nixlore.dev>
In-Reply-To: <560952@nixpkgs.nixlore.dev>
References: <560952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560952#issuecomment-5573774446
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It looks like upstream has just merged a fix at https://github.com/simdutf/simdutf/commit/1f8ef080486c31cbd70db21a05a008700eb03aae, so we may not need to disable the check. I'll verify if the fix works.
