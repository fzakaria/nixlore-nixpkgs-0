From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.1.14 -> 1.1.20
Date: Thu, 15 Jan 2026 04:46:24 +0000
Message-ID: <479993.c3752887573@nixpkgs.nixlore.dev>
In-Reply-To: <479993@nixpkgs.nixlore.dev>
References: <479993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479993#issuecomment-3752887573
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's weird that the build still failed with `error: Invalid DNS result order`, caused by `models-dev`. Is this an expected result? I found that `models-dev` also failed in https://github.com/NixOS/nixpkgs/pull/479617.

Yes, this is expected. I'm not sure myself why the combination of Bun v1.3.6, `x86_64-darwin`, and models-dev fails.
