From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nixDependencies`, `lixPackageSets`: prevent redundant updates
Date: Sun, 19 Oct 2025 10:08:07 +0000
Message-ID: <453491.c3419546906@nixpkgs.nixlore.dev>
In-Reply-To: <453491@nixpkgs.nixlore.dev>
References: <453491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453491#issuecomment-3419546906
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't prevent updates as `updateScript` wasn't used to create those PRs.

> Alternatively, whole package sets could be disabled.

This is really the only way to prevent these PRs. https://github.com/nix-community/infra/commit/e035901ce2b71a742c43f5b14aabcd22581cc6c9
