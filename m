From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: 0.42.0 -> 1.0.0
Date: Mon, 23 Mar 2026 14:52:09 +0000
Message-ID: <498876.c4111232340@nixpkgs.nixlore.dev>
In-Reply-To: <498876@nixpkgs.nixlore.dev>
References: <498876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498876#issuecomment-4111232340
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin doesn't allow local networking by default
It must be enabled with `__darwinAllowLocalNetworking = true;`

Here's an exemple I found: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/prow/package.nix#L68-L70
