From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish 4.0.8 on x86_64-darwin
Date: Sat, 27 Sep 2025 13:50:04 +0000
Message-ID: <444529.c3341738190@nixpkgs.nixlore.dev>
In-Reply-To: <444529@nixpkgs.nixlore.dev>
References: <444529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444529#issuecomment-3341738190
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jasonxue1 I've built x86_64-darwin twice now through Rosetta 2, and both times the cargo-test passed.

```
fish-x86_64-darwin> 181/181 Test #181: cargo-test ...............................   Passed   51.45 sec
```

Have you tried building fish yourself locally?
