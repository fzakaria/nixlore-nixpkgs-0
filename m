From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intell-media-sdk: build error
Date: Wed, 03 Dec 2025 21:40:21 +0000
Message-ID: <432403.c3608957417@nixpkgs.nixlore.dev>
In-Reply-To: <432403@nixpkgs.nixlore.dev>
References: <432403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432403#issuecomment-3608957417
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is that Google Test 1.17.0 requires C++17 or later, but the Intel Media SDK project doesn't explicitly set a C++ standard, so it defaults to an older standard that's incompatible with the newer GTest version.
> 
> Since this package is end-of-life _and_ has known security vulnerabilities - disabling the tests is the most pragmatic solution.

I mean, surely it'd be easier to just explicitly set the C++ version like the example above? Especially given that in this case, there isn't an alternative package that can do the same job.
