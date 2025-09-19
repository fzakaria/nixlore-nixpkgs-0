From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxManualConfig: Handle only y and m in readConfig, plus one minor fix
Date: Fri, 19 Sep 2025 16:56:13 +0000
Message-ID: <444250.c3312962377@nixpkgs.nixlore.dev>
In-Reply-To: <444250@nixpkgs.nixlore.dev>
References: <444250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444250#issuecomment-3312962377
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue, I believe, is that handling anything other than `y` and `m` is more trouble than its worth, because the worth is zero. I'm going to investigate a bit more over the weekend.
