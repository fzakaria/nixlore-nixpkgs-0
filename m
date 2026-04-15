From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: `font-subset` engine binary is no longer +x on nixos-unstable
Date: Wed, 15 Apr 2026 17:07:05 +0000
Message-ID: <510355.c4253985909@nixpkgs.nixlore.dev>
In-Reply-To: <510355@nixpkgs.nixlore.dev>
References: <510355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510355#issuecomment-4253985909
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed bug report!

This issue was introduced by a change to the way atrifacts are packaged in https://github.com/NixOS/nixpkgs/pull/500309.

We are attempting to revert that PR for a few reasons in https://github.com/NixOS/nixpkgs/pull/509235, artifact regressions such as this being one of them.

Once that PR is in it should solve the problem.
