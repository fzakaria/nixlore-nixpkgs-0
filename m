From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] nixos/system: fix build with structuredAttrs
Date: Mon, 18 May 2026 19:43:33 +0000
Message-ID: <521677.c4481388149@nixpkgs.nixlore.dev>
In-Reply-To: <521677@nixpkgs.nixlore.dev>
References: <521677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521677#issuecomment-4481388149
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this also fixes the following tests for me:

- `nixosTests.ipv6`
- `nixosTests.predictable-interface-names.unpredictable`
- `nixosTests.predictable-interface-names.unpredictableNetworkd`
- `nixosTests.predictable-interface-names.unpredictableNetworkdSystemdStage1`
- `nixosTests.predictable-interface-names.unpredictableSystemdStage1`

However, I'm not sure if this is just because the tests might be flaky or because they were also affected by this problem. When testing with the current staging-next commit, those tests failed for me, though.
