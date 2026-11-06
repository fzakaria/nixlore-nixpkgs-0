From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monolith: 2.10.1 -> 2.12.0
Date: Fri, 06 Nov 2026 17:36:18 +0000
Message-ID: <581538.r5804392739@nixpkgs.nixlore.dev>
In-Reply-To: <581538@nixpkgs.nixlore.dev>
References: <581538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581538#pullrequestreview-5804392739
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

2.12.0 has been released upstream.
This now also vendors a copy of aws-lc, which will break once staging-next is merged.
Please add pkg-config back and aws-lc as a build input and either wait for staging-next to get merged or retarget to staging-next.
