From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: sign on macOS
Date: Tue, 07 Jul 2026 08:54:30 +0000
Message-ID: <539109.r4643326810@nixpkgs.nixlore.dev>
In-Reply-To: <539109@nixpkgs.nixlore.dev>
References: <539109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539109#pullrequestreview-4643326810
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Clear approval. I can replicate that MacOS 26.5.2 kills the bin/zotero binary without this PR (I guess this is a macos change, as I'm sure it previously worked). With this PR, zotero launches as expected.

I also used targetPlatform where hostPlatform should be used. Thanks!

Reviewed-by: Mynacol <Mynacol@users.noreply.github.com>
