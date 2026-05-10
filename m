From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-*: enable separateDebugInfo if not already enabled
Date: Sun, 10 May 2026 14:32:31 +0000
Message-ID: <518637.c4415533810@nixpkgs.nixlore.dev>
In-Reply-To: <518637@nixpkgs.nixlore.dev>
References: <518637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518637#issuecomment-4415533810
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please split the single commit into one per file?

Is there a compelling reason for this? I considered doing this, but this change is arguably a single logical unit. It's plausible it could result in a merge conflict, but then individual commits means resolving 23 small merge conflicts rather than one large one, which is arguably far more tedious.
