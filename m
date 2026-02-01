From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ufo-extractor: init at 0.8.1
Date: Sun, 01 Feb 2026 13:48:21 +0000
Message-ID: <482691.c3831081541@nixpkgs.nixlore.dev>
In-Reply-To: <482691@nixpkgs.nixlore.dev>
References: <482691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482691#issuecomment-3831081541
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should also try and add `pytestCheckHook` to `nativeCheckInputs` to try and make the tests suit work. Ex: https://nixos.org/manual/nixpkgs/stable/#handling-dependencies
