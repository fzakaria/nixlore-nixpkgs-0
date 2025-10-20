From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/login: Fix uaccess test.
Date: Mon, 20 Oct 2025 03:36:30 +0000
Message-ID: <453603.r3354947119@nixpkgs.nixlore.dev>
In-Reply-To: <453603@nixpkgs.nixlore.dev>
References: <453603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453603#pullrequestreview-3354947119
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `nixosTests.login`  and `nixosTests.latestKernel.login` on aarch64-linux

Bummer that we're shipping 258 to users with a known regression, but this really hopefully should be work-around-able.

Reviewed-by: dramforever <dramforever@users.noreply.github.com>
