From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] gfal2: fix build with gcc 16 and fix enablePluginStatus.dcap
Date: Wed, 07 Oct 2026 11:29:03 +0000
Message-ID: <571074.c6036967107@nixpkgs.nixlore.dev>
In-Reply-To: <571074@nixpkgs.nixlore.dev>
References: <571074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571074#issuecomment-6036967107
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for pointing out!

I'll backport just the `enablePluginStatus.dcap` for now, and backport the fix for GCC 16 in the future in case we need to backport gfal2 version bumps (which will likely revert the patching at our side).
