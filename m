From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Thu, 07 Aug 2025 16:30:12 +0000
Message-ID: <431612.c3164934259@nixpkgs.nixlore.dev>
In-Reply-To: <431612@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#issuecomment-3164934259
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `pymatgen` succeeds on my local machine, even on this PR. I suspect there are build impurities at play. Maybe tests fail on low RAM? not sure, but whatever the case i don't think it is actually truly broken.
