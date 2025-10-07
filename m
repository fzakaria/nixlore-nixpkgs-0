From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: bugfix to override CMake warning
Date: Tue, 07 Oct 2025 13:25:28 +0000
Message-ID: <449281.c3376888659@nixpkgs.nixlore.dev>
In-Reply-To: <449281@nixpkgs.nixlore.dev>
References: <449281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449281#issuecomment-3376888659
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How many dependents exist for this software? Keeping abandonware isn't ideal imo, is there no updates to any of the dependents that could drop their need for this?

@Frontear great Q, I linked the Issue asking the the maintainers of the library that was impacted for me, looks like just a few things do based on a code search. Hopefully these libraries will prioritize removing it. In the case of insightface it sounds like it's been low priority because they use some sort of data type within the library not the library itself. Not ideal, hopefully they can extract soon.
