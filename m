From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: termbench-pro
Date: Fri, 28 Nov 2025 13:51:16 +0000
Message-ID: <465358.c3589418846@nixpkgs.nixlore.dev>
In-Reply-To: <465358@nixpkgs.nixlore.dev>
References: <465358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465358#issuecomment-3589418846
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's pulled in by `environment.enableAllTerminfo = true`, which you may also have set.
