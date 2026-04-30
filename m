From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.*: enable packages that build on aarch64-darwin
Date: Thu, 30 Apr 2026 10:24:54 +0000
Message-ID: <513246.r4204340496@nixpkgs.nixlore.dev>
In-Reply-To: <513246@nixpkgs.nixlore.dev>
References: <513246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513246#pullrequestreview-4204340496
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make sure the two `haskellPackages.*` commits are atomic, i.e. regenerate hackage-packages on *each* of them, not in a separate single commit afterwards.
