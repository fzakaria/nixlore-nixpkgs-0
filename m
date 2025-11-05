From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Wed, 05 Nov 2025 01:02:35 +0000
Message-ID: <457424.c3488633400@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3488633400
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly think the entire "propagating gcc" think is actually correct for nvcc. Best is probably to find some way to strip out the references since it seems to be just metadata - I'm not sure where there is some case where someone would want to have an nvcc string in the binary. Maybe there is a way to specifically strip the references from the fatbin sections?
