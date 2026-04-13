From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 13 Apr 2026 06:59:08 +0000
Message-ID: <507728.c4234432554@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4234432554
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case our only option is probably FHSenv or (!)an wrapper

@Scrumplex What about https://github.com/NixOS/nixpkgs/pull/507728/changes/0e6d04f6d45350bdc0c61a857608bb788fee2478 ? We can just boostrap ourselves, Discord has only just just moved away what we need to a different end point and added annoying cli in the way that we can entirely bypass, if in the future they improve their CLI to be able to do versioning then we can switch back to it
