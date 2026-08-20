From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: 2.12.2 -> 2.13.1
Date: Thu, 20 Aug 2026 15:16:05 +0000
Message-ID: <554561.c5357897261@nixpkgs.nixlore.dev>
In-Reply-To: <554561@nixpkgs.nixlore.dev>
References: <554561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554561#issuecomment-5357897261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This technically produces a different binary from #554539 since this is built with go 1.27, which is more usual for how this package has been maintained than the ryantm PR.

That is not the point. golangci-lint must be built with 1.27 to support 1.27, but due to too many internalities we cannot just track the latest version.
