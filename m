From: "alexma233" <alexma233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composia: init at 0.4.0
Date: Wed, 13 May 2026 09:36:15 +0000
Message-ID: <515061.c4439500076@nixpkgs.nixlore.dev>
In-Reply-To: <515061@nixpkgs.nixlore.dev>
References: <515061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515061#issuecomment-4439500076
X-GitHub-Login: alexma233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Thanks for raising this.

I think Composia meets the intent of the guideline enough to be considered: it is publicly released, documented, actively maintained upstream, and intended for other self-hosters who want a lightweight Docker Compose control plane. I am also the upstream author and am willing to maintain the nixpkgs package through at least a full Nixpkgs release cycle.

I agree it is still early, so I am fine with the committer making the final call here. If the consensus is that it should live in NUR first, I can close this PR and revisit nixpkgs after more external usage.
