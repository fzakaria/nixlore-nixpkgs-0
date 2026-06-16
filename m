From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.comet-ml: 3.55.0 -> 3.58.1
Date: Tue, 16 Jun 2026 21:47:32 +0000
Message-ID: <532236.rc3424232423@nixpkgs.nixlore.dev>
In-Reply-To: <532236.rc3419546806@nixpkgs.nixlore.dev>
References: <532236@nixpkgs.nixlore.dev> <532236.rc3419546806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532236#discussion_r3424232423
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix

True, but the `pytestCheckHook` yields the same result as the `unittestCheckHook` here: `Ran 0 tests`...

Also, the number/size of test dependencies in this case is in fact somewhat atrocious... 🤷🏻
