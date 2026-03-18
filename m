From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: use substituteInPlace for cache behavior
Date: Wed, 18 Mar 2026 05:57:50 +0000
Message-ID: <500893.c4079956293@nixpkgs.nixlore.dev>
In-Reply-To: <500893@nixpkgs.nixlore.dev>
References: <500893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500893#issuecomment-4079956293
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how #416531 was initially written (except it ran in postInstall), and I've run karakeep with that patch through 0.26 (±.01) to 0.30 without problem.
