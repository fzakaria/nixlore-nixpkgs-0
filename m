From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 8.1.2 -> 8.2.0
Date: Tue, 17 Feb 2026 21:30:16 +0000
Message-ID: <490950.r3816404562@nixpkgs.nixlore.dev>
In-Reply-To: <490950@nixpkgs.nixlore.dev>
References: <490950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490950#pullrequestreview-3816404562
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, builds, and works.

Upstream added `typing-extensions` as a dep for Python ≤ 3.10, but we just dropped 3.10, so I'm okay with merging the automated bump.

Reviewed-by: DeeUnderscore <DeeUnderscore@users.noreply.github.com>
