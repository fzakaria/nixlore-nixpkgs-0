From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yet-another-cloudwatch-exporter: init at 0.67.0
Date: Tue, 11 Aug 2026 15:35:46 +0000
Message-ID: <547172.r4907881557@nixpkgs.nixlore.dev>
In-Reply-To: <547172@nixpkgs.nixlore.dev>
References: <547172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547172#pullrequestreview-4907881557
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks. I've raised a required change so we get tests.

If tests fail you can follow this pattern to cleanly skip them:
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gr/grype/package.nix#L93-L123

If it mounts a server on 127.0.0.1 during the tests `__darwinAllowLocalNetworking = true;` may be needed for darwin to work. We can see that with a nixpkgs-review after the tests are running again
