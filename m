From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: add knownVulnerabilities to outdated branches
Date: Fri, 06 Nov 2026 16:02:35 +0000
Message-ID: <579571.c6689289869@nixpkgs.nixlore.dev>
In-Reply-To: <579571@nixpkgs.nixlore.dev>
References: <579571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579571#issuecomment-6689289869
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we should just drop these. There's no reason to keep them in-tree if upstream is not maintaining them anymore. If people are using them, they can just pin Nixpkgs or use a stable branch. But this is better than nothing.
