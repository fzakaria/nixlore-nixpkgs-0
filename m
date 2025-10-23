From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocblas: move tests and benchmarks to passthru.tests
Date: Thu, 23 Oct 2025 15:44:53 +0000
Message-ID: <454088.c3437739071@nixpkgs.nixlore.dev>
In-Reply-To: <454088@nixpkgs.nixlore.dev>
References: <454088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454088#issuecomment-3437739071
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test and bench data bloated rocblas' closure size by around 1.1G.

Can we instead cleanup the mess at postInstall or something? This is already acceptable but I would prefer if we built the tests.
