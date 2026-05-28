From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: fix matplotlib warning in machine-learning; python314Packages.rapidocr: fix compatibility with Immich
Date: Thu, 28 May 2026 20:09:31 +0000
Message-ID: <522428.c4567800334@nixpkgs.nixlore.dev>
In-Reply-To: <522428@nixpkgs.nixlore.dev>
References: <522428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522428#issuecomment-4567800334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of those imports seem to lead to matplotlib.
And look at this: https://github.com/deepinsight/insightface/commit/70f3269ea628d0658c5723976944c9de414e96f8#diff-bae00fcdbd7ba0f3a0b40a9bacff918430d77ad7936ed1eb99f2a8fc4196c2e0L58 :tada:
