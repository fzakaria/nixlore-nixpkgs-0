From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.protoletariat
Date: Mon, 09 Mar 2026 00:28:09 +0000
Message-ID: <498062.c4020376125@nixpkgs.nixlore.dev>
In-Reply-To: <498062@nixpkgs.nixlore.dev>
References: <498062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498062#issuecomment-4020376125
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure was caused by https://github.com/NixOS/nixpkgs/pull/482364, and i was able to pass the tests rolling back `mypy-protobuf` to `3.6.0`
