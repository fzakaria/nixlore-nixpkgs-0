From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamtype: 0.9.1 -> 0.9.2
Date: Wed, 08 Jul 2026 20:20:28 +0000
Message-ID: <539655.c4918865661@nixpkgs.nixlore.dev>
In-Reply-To: <539655@nixpkgs.nixlore.dev>
References: <539655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539655#issuecomment-4918865661
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it might be possible to build debug to run the tests and build release as the binary to copy to nix store.

That would double the build time though? Rather maybe patch the tests to use the release binary.
