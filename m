From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [26.05] rush-lyrics: init at 7.2.0
Date: Mon, 28 Sep 2026 13:46:55 +0000
Message-ID: <560856.c5871172737@nixpkgs.nixlore.dev>
In-Reply-To: <560856@nixpkgs.nixlore.dev>
References: <560856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560856#issuecomment-5871172737
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the package limited just to `x86_64-linux`? It runs on JVM, does it not support `aarch64-linux` nor `aarch64-darwin`?

*Also, I personally would prefer next time to use cherry-pick and add additional commit with changes needed for the backport, as there's a check in GitHub Actions that the cherry-picked commits are the same.*
