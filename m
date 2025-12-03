From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: add withAudit (default false)
Date: Wed, 03 Dec 2025 21:32:19 +0000
Message-ID: <467604.c3608924056@nixpkgs.nixlore.dev>
In-Reply-To: <467604@nixpkgs.nixlore.dev>
References: <467604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467604#issuecomment-3608924056
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that leaving out the buildInputs with the configure flag causes a build failure, and that the two ldflags are also necessary on static.

Both static and non-static builds still work and this shouldn't cause any rebuilds in the normal package set.
