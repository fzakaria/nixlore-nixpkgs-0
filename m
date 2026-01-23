From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wannier90: relax numerical thresholds
Date: Fri, 23 Jan 2026 10:48:12 +0000
Message-ID: <481917.c3789637435@nixpkgs.nixlore.dev>
In-Reply-To: <481917@nixpkgs.nixlore.dev>
References: <481917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481917#issuecomment-3789637435
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I would argue, that in that case we should probably rather not override stdenv for wannier90. Anyway. In this case I will close this PR here and remove the stdenv override in NixOS-QChem.
