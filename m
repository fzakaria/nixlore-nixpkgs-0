From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.stdenv: use system from stdenv.{build,host}Platform
Date: Tue, 30 Sep 2025 20:36:55 +0000
Message-ID: <447555.c3353722453@nixpkgs.nixlore.dev>
In-Reply-To: <447555@nixpkgs.nixlore.dev>
References: <447555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447555#issuecomment-3353722453
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to think through whether hostPlatform was the right one — the closest to what we had before would be buildPlatform, but maybe it doesn't matter.  If you've already done that thinking I'm happy to trust your judgement, and the rest looks good to me.
