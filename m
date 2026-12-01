From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencsg: fix runtime loading of libGL
Date: Tue, 01 Dec 2026 10:26:34 +0000
Message-ID: <595136.c7308195649@nixpkgs.nixlore.dev>
In-Reply-To: <595136@nixpkgs.nixlore.dev>
References: <595136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595136#issuecomment-7308195649
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, this fix should ultimately come from upstream.

I leave whether we should disable the test for now up to you, I do not think Hydra builds on bcachefs and you will likely not encounter this if you can pull in the binary release from the cache. If you want, you can tag me for review on a PR.
