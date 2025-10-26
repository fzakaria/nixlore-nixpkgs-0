From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] double-conversion: add pkg-config and testing
Date: Sun, 26 Oct 2025 23:20:01 +0000
Message-ID: <456027.c3449005424@nixpkgs.nixlore.dev>
In-Reply-To: <456027@nixpkgs.nixlore.dev>
References: <456027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456027#issuecomment-3449005424
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is adding `.pc` files to packages that don't support them upstream something we should get doing? They're nice to have of course, but it makes it easy to author programs that can't be built outside of a Nixpkgs environment without realizing it, and goes against our general inclination to minimize our divergence from upstreams and work with them for non-essential improvements.
