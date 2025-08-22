From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Fri, 22 Aug 2025 14:41:52 +0000
Message-ID: <434827.c3214621464@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3214621464
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA does still ship the runfile installer, but `cudatoolkit-legacy-runfile` can probably be removed. I’m not so sure about `cudatoolkit`, however — some projects assume all dependencies are in a single directory and updating them to properly specify their dependencies isn’t always feasible, so I think it helps to keep it around.

I’ll try running another nixpkgs-review later today.
