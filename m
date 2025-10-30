From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.getOutput: return package as-is when output is missing
Date: Thu, 30 Oct 2025 05:23:50 +0000
Message-ID: <456905.c3466179638@nixpkgs.nixlore.dev>
In-Reply-To: <456905@nixpkgs.nixlore.dev>
References: <456905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456905#issuecomment-3466179638
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit hazy (haven't slept the night) but I'm having second thoughts, even though I remember [being convinced earlier](https://github.com/NixOS/nixpkgs/pull/437723/files#r2466784947): https://github.com/NixOS/nixpkgs/pull/437723/files#r2476449474.

In addition to there being a smaller solution for opencv, I think not letting `mkDerivation` choose `dev` is, partly, intended behaviour: e.g. when trying to prevent propagation and shrink closures... waiting for other opinions
