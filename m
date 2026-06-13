From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: remove discontinued package
Date: Sat, 13 Jun 2026 02:08:27 +0000
Message-ID: <530186.c4697110787@nixpkgs.nixlore.dev>
In-Reply-To: <530186@nixpkgs.nixlore.dev>
References: <530186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530186#issuecomment-4697110787
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In #480338 we marked the package as "insecure". Now that we're in the 26.11 cycle, we should consider removing the package altogether.

Need to consider whether this timeline aligns with #520061, which suggests a warning should exist for a _full_ release cycle before converting to a throw.

If we think that should apply to nexusmods-app, then we shouldn't remove it until after 26.11 is released, as the `knownVulnerabilities` was introduced in 26.05.
