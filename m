From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-agent: Fix build on aarch64-darwin
Date: Wed, 26 Nov 2025 15:16:52 +0000
Message-ID: <463879.c3581791789@nixpkgs.nixlore.dev>
In-Reply-To: <463879@nixpkgs.nixlore.dev>
References: <463879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463879#issuecomment-3581791789
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If older compilers are not affected by this, can't we just build hercules-ci-agent with GHC 9.8.4 for now?

9.8.4 is also affected. I believe 9.8.2 is the latest in the 9.8 series without the linker changes that cause the build failure.
