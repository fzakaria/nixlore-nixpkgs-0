From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: inkscape
Date: Mon, 04 May 2026 07:21:50 +0000
Message-ID: <516192.c4369014064@nixpkgs.nixlore.dev>
In-Reply-To: <516192@nixpkgs.nixlore.dev>
References: <516192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516192#issuecomment-4369014064
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried build it locally and it worked without any problem.

Since you say hydra has a different output hash, it's likely some of the build inputs are overridden in your environment. Without that information it's impossible to reproduce the problem.
