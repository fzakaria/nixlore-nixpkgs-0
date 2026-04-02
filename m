From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Thu, 02 Apr 2026 19:11:07 +0000
Message-ID: <504509.c4179935399@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4179935399
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless they are deleted/moved during the run

This is what seems to happen the tests appear to roundtrip an initial test input a couple of times: https://github.com/jgm/pandoc/blob/0f79a1f627f7aad9cfa1cb5857f6fbf7d5f8dfb5/test/Tests/Old.hs#L234-L250
