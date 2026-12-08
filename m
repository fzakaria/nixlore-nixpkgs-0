From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.expect_5: backport patches to fix build with Clang 23
Date: Tue, 08 Dec 2026 01:42:36 +0000
Message-ID: <593164.r6232796742@nixpkgs.nixlore.dev>
In-Reply-To: <593164@nixpkgs.nixlore.dev>
References: <593164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593164#pullrequestreview-6232796742
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

patches look good, indeed fixes builds, and this was used extensively in the hydra jobset where it seems to have done its job fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
