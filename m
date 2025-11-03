From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build for Glibc
Date: Mon, 03 Nov 2025 10:45:12 +0000
Message-ID: <458027.c3479901214@nixpkgs.nixlore.dev>
In-Reply-To: <458027@nixpkgs.nixlore.dev>
References: <458027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458027#issuecomment-3479901214
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah seems there is more pie related things in that tree than just the flag drop, and the flag drop alone breaks.
Let's merge this, the glibc build works and re-adding the pie disable makes the musl build work on master too, plus you say it works on `staging-next`. Should be good enough then.
