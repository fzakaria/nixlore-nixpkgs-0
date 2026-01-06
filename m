From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 13.2.0 -> 14.2.0
Date: Tue, 06 Jan 2026 11:43:19 +0000
Message-ID: <472110.c3714398043@nixpkgs.nixlore.dev>
In-Reply-To: <472110@nixpkgs.nixlore.dev>
References: <472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472110#issuecomment-3714398043
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After someone has bisected the upstream commit that broke the tests on aarch64-linux, I reverted that upstream patch and it builds fine now (that's what I just pushed). I'm keeping this PR marked as a draft because I believe upstream will want to make an effort to fix this a bit more properly. The branch of this PR is still available in case someone strongly needs the latest and greatest xsimd 14.0.0 on `aarch64-linux`.
