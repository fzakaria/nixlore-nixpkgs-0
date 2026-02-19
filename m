From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: fails to start from master (c87bac051e49) with missing module
Date: Thu, 19 Feb 2026 15:56:11 +0000
Message-ID: <492121.c3928169038@nixpkgs.nixlore.dev>
In-Reply-To: <492121@nixpkgs.nixlore.dev>
References: <492121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492121#issuecomment-3928169038
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce, bisected to https://github.com/NixOS/nixpkgs/pull/488068
