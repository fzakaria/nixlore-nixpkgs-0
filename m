From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.git: 2.31pre20250712_b1245123 -> 2.32pre20250919_07b96c1d
Date: Thu, 18 Sep 2025 18:58:58 +0000
Message-ID: <444089.c3309166596@nixpkgs.nixlore.dev>
In-Reply-To: <444089@nixpkgs.nixlore.dev>
References: <444089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444089#issuecomment-3309166596
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron you will have to disable some TOML tests in the functional test suite that will only pass for toml11 > 4.0. toml11 bump is already in staging https://github.com/NixOS/nixpkgs/pull/442682, but it will be some time until we can land it on master. Let's disable the failing tests for now?
