From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: drop darwin workarounds for infrec
Date: Fri, 31 Jul 2026 11:29:04 +0000
Message-ID: <480591.r4828054932@nixpkgs.nixlore.dev>
In-Reply-To: <480591@nixpkgs.nixlore.dev>
References: <480591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480591#pullrequestreview-4828054932
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look fine to me. I don't have the ability to test the darwin build, but it seems there's no change to the aarch64-linux and x86_64-linux builds of `gitMinimal` and `git`, and I can evaluate `legacyPackages.aarch64-darwin.gitFull` successfully.

Reviewed-by: me-and <me-and@users.noreply.github.com>
