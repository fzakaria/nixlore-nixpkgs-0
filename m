From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.4.25 -> 6.4.47
Date: Sat, 15 Nov 2025 05:25:51 +0000
Message-ID: <461797.r3467715836@nixpkgs.nixlore.dev>
In-Reply-To: <461797@nixpkgs.nixlore.dev>
References: <461797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461797#pullrequestreview-3467715836
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to add
```nix
meta.changelog = "https://github.com/praat/praat.github.io/releases/tag/${src.tag}";
