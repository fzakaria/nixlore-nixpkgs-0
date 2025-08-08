From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: packaging cleanup
Date: Fri, 08 Aug 2025 21:02:42 +0000
Message-ID: <432010.c3169280718@nixpkgs.nixlore.dev>
In-Reply-To: <432010@nixpkgs.nixlore.dev>
References: <432010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432010#issuecomment-3169280718
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, nixpkgs-review will try to rebuild _a lot_ of packages, for the same reason changes to Git get merged into staging rather than master.  If you started your branch off staging, you'll also need to rebuild a lot of packages that would normally be downloaded from Hydra's builds, but the changes being in staging mean Hydra hasn't yet built them.
