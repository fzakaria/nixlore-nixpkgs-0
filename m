From: "tpansino" <tpansino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_18.compiler-rt: fix Darwin build
Date: Mon, 22 Jun 2026 22:07:03 +0000
Message-ID: <523142.c4773500942@nixpkgs.nixlore.dev>
In-Reply-To: <523142@nixpkgs.nixlore.dev>
References: <523142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523142#issuecomment-4773500942
X-GitHub-Login: tpansino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that using the current version from `unstable` fixes the issue thanks to https://github.com/NixOS/nixpkgs/pull/530348.

No backport to 26.05 as of yet.
