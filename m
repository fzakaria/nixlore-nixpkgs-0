From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocblas: move tests and benchmarks to passthru.tests
Date: Thu, 23 Oct 2025 15:50:48 +0000
Message-ID: <454088.c3437768657@nixpkgs.nixlore.dev>
In-Reply-To: <454088@nixpkgs.nixlore.dev>
References: <454088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454088#issuecomment-3437768657
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we instead cleanup the mess at postInstall or something? This is already acceptable but I would prefer if we built the tests.

How does multi-output and moving them to either bench/test or a combined test output sound? Specific split depends on whether they can be split cleanly.
