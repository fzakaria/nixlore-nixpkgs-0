From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-exporter: 1.0.0 -> 1.1.0
Date: Sun, 02 Aug 2026 16:33:10 +0000
Message-ID: <548297.r4839180449@nixpkgs.nixlore.dev>
In-Reply-To: <548297@nixpkgs.nixlore.dev>
References: <548297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548297#pullrequestreview-4839180449
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why we need the timeout option -- isn't that rather "advanced"? I would think that users who need it can use extraFlags. (I guess the same can be said for serverID?)
