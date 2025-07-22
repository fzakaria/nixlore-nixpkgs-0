From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] microsoft-edge: 138.0.3351.83 -> 138.0.3351.95
Date: Tue, 22 Jul 2025 01:59:47 +0000
Message-ID: <427270.r3040546097@nixpkgs.nixlore.dev>
In-Reply-To: <427270@nixpkgs.nixlore.dev>
References: <427270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427270#pullrequestreview-3040546097
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Includes the hash which fixes CVE. LGTM.

EDIT: I reviewed the warnings from the github action, it all seems fine. The maintainer stuff would be needed because I added my name to the microsoft-edge package. (I never would have done that if I saw the changelog had CVE, I only noticed after I pushed. Whoops)

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
