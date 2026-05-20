From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Wed, 20 May 2026 10:21:03 +0000
Message-ID: <514623.c4497337202@nixpkgs.nixlore.dev>
In-Reply-To: <514623@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#issuecomment-4497337202
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I don't really see the point of adding this package with the current state of things. Since the license is unfree it won't be published to the binary cache anyway, so that benefit of being in nixpkgs doesn't apply to the package. Also there's no companion NixOS module that would add something on top.

Once/If JetBrains releases full kotlin-lsp sources, we can start over with a from source build that hopefully has an open source license. Until then people who really need the package can just copy the drv to their configs.
