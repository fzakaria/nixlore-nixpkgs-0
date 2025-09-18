From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Fix $dev/.../source/arch for arm64 COMPAT_VDSO=y
Date: Thu, 18 Sep 2025 16:43:33 +0000
Message-ID: <444051.c3308499786@nixpkgs.nixlore.dev>
In-Reply-To: <444051@nixpkgs.nixlore.dev>
References: <444051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444051#issuecomment-3308499786
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we should explicitly disable `CONFIG_COMPAT_VDSO` given the very marginal case in its description. (Separate to this change, of course.)
