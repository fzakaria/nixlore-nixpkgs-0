From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvdpau-va-gl: fix build with cmake4
Date: Tue, 07 Oct 2025 11:52:26 +0000
Message-ID: <449409.c3376543578@nixpkgs.nixlore.dev>
In-Reply-To: <449409@nixpkgs.nixlore.dev>
References: <449409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449409#issuecomment-3376543578
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should prefer patches over CLI flags, because patches will fail once upstream adjusts their cmake. CLI flags will be forgotten and cause breakages down the line.
And trofis PR should have beem merged to master (well, staging-next at the time), i intended to fix that.
