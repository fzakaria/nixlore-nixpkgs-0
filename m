From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Thu, 07 Aug 2025 15:02:32 +0000
Message-ID: <431612.c3164569765@nixpkgs.nixlore.dev>
In-Reply-To: <431612@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#issuecomment-3164569765
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pymatgen` is broken on python 3.13. With python 3.14 becoming a thing soon (and 3.12 being dropped then), i don't think that break is super critical. But just to be sure, i'll run the build on master again.
