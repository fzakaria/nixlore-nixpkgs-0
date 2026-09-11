From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.hickory-dns: add basic zone query test
Date: Fri, 11 Sep 2026 18:06:12 +0000
Message-ID: <562104.c5638714263@nixpkgs.nixlore.dev>
In-Reply-To: <562104@nixpkgs.nixlore.dev>
References: <562104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562104#issuecomment-5638714263
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat, I didn't know about that repo for getting an automated invitation re-sent. Thanks.

This is a pretty simple test, but I wanted something that could be a basic smoke test of the package we build. Then when updating hickory we can run `nix build -f . hickory-dns.tests` to get a basic validation that the package and module still work as intended at runtime.
