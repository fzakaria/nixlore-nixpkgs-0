From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: 0.10.1 -> 0.10.1-unstable-2026-05-06
Date: Wed, 20 May 2026 09:32:12 +0000
Message-ID: <521941.c4496777707@nixpkgs.nixlore.dev>
In-Reply-To: <521941@nixpkgs.nixlore.dev>
References: <521941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521941#issuecomment-4496777707
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream merged the fixes i had in patches here and also adjusted their detection of whether bsd or gnu `stat`/`sed` is in use, i think this is about ready to get an actual review now. We likely won't be dropping fuse2 any time soon, so if the decision is to wait for an actual 0.11 release, i'd be happy with that too, but will defer to @baloo for that decision.
