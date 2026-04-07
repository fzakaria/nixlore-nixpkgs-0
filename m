From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.11] python3Packages.gradio: mark insecure
Date: Tue, 07 Apr 2026 11:33:53 +0000
Message-ID: <500876.c4198647499@nixpkgs.nixlore.dev>
In-Reply-To: <500876@nixpkgs.nixlore.dev>
References: <500876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500876#issuecomment-4198647499
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `nixos-unstable` the expectation is to get breaking changes every now and then, on `nixos-xx.yy` the expectation is not. Marking it insecure does not force anyone to migrate, it just notifies them via an overrideable eval failure. Silently migrating to gradio 6 on `nixos-xx.yy` is IMO the worse option.
