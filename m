From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 30 Jun 2026 09:57:42 +0000
Message-ID: <494870.r4599281024@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#pullrequestreview-4599281024
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For any reviewers: `NIXPKGS_ALLOW_INSECURE=1 nix build --impure github:efficacy38/nixpkgs#nixosTests.kopia`

The test doesn't evaluate at the moment, as `minio` is marked insecure currently. With `NIXPKGS_ALLOW_INSECURE` set, it passes properly.

Reviewed-by: kilyanni <kilyanni@users.noreply.github.com>
