From: "AlexeyRaga" <AlexeyRaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.semver: 0.11.6 -> 0.11.7
Date: Thu, 18 Sep 2025 02:26:04 +0000
Message-ID: <440843.c3305172225@nixpkgs.nixlore.dev>
In-Reply-To: <440843@nixpkgs.nixlore.dev>
References: <440843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440843#issuecomment-3305172225
X-GitHub-Login: AlexeyRaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @r-ryantm, could you please add
```
aarch64-darwin
x86_64-darwin
```
to the PR?
It's a Rust package, it builds fine, just needs to be listed as supported, and piggy-backing on your PR is faster than waiting for it to be merged and making another one ;)
