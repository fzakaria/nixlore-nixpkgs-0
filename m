From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 18:38:49 +0000
Message-ID: <472017.c3671659996@nixpkgs.nixlore.dev>
In-Reply-To: <472017@nixpkgs.nixlore.dev>
References: <472017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472017#issuecomment-3671659996
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fine to backport treewide's in general, if the expectation is that this will be a net-win in maintainability. If that treewide causes many backports to be conflicted, then a backport of the treewide makes sense, imho.
