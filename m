From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Sun, 16 Aug 2026 10:54:07 +0000
Message-ID: <494870.c5307074753@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#issuecomment-5307074753
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For any reviewers should be worked: nix build github:efficacy38/nixpkgs#nixosTests.kopia

I remove the minio dependency so it should works when running nix build without NIXPKGS_ALLOW_INSECURE~
