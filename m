From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysocks: modernize and migrate to pyproject
Date: Fri, 22 May 2026 13:56:06 +0000
Message-ID: <523010.c4519332503@nixpkgs.nixlore.dev>
In-Reply-To: <523010@nixpkgs.nixlore.dev>
References: <523010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523010#issuecomment-4519332503
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

42472 rebuilds that could've been avoided with content-addressed derivations, because before and after this PR `nix store make-content-addressed` gives the same result.
