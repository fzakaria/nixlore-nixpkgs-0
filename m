From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: don't pull qtbase into cross-compiled builds
Date: Thu, 05 Feb 2026 18:46:47 +0000
Message-ID: <487060.c3855518508@nixpkgs.nixlore.dev>
In-Reply-To: <487060@nixpkgs.nixlore.dev>
References: <487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487060#issuecomment-3855518508
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's one more reason I chose `staging`: I have a couple of other PRs that can target only `staging` and it'll be mildly useful to have this commit in the same branch. Yeah, it'll get merged back from `master` too, but it'll take slightly more time.

So, if you don't mind, I'd prefer `staging`. But again: not a big deal.
