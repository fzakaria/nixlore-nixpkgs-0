From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.87 -> 0.9.88
Date: Sat, 18 Oct 2025 07:41:43 +0000
Message-ID: <453148.c3417950658@nixpkgs.nixlore.dev>
In-Reply-To: <453148@nixpkgs.nixlore.dev>
References: <453148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453148#issuecomment-3417950658
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we somehow filter pnpm deps that are to be fetched?
I noticed windows deps are fetched during build, skipping those would save time and energy.
