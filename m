From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomadnet: Init at 1.0.1
Date: Thu, 21 May 2026 17:30:18 +0000
Message-ID: <518805.r4339202890@nixpkgs.nixlore.dev>
In-Reply-To: <518805@nixpkgs.nixlore.dev>
References: <518805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518805#pullrequestreview-4339202890
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For some reason `nixpkgs-review` claims there's nothing to be built, but I can checkout your branch and build it just fine, so looks good to me!

You might need to set [`__structuredAttrs = true;`](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-167) in the original `nomadnet/package.nix` in a second commit to satisfy the CI though

Reviewed-by: TheColorman <TheColorman@users.noreply.github.com>
