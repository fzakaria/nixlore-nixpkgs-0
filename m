From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hugo: 0.155.3 -> 0.158.0
Date: Sat, 21 Mar 2026 18:12:40 +0000
Message-ID: <501960.c4103875763@nixpkgs.nixlore.dev>
In-Reply-To: <501960@nixpkgs.nixlore.dev>
References: <501960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501960#issuecomment-4103875763
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `github.com` resolves fine on my host. Do I need to set anything up to support this kind of test? I'm new to nixpkgs contribution, so this led me to believe that checks were intentionally run in a network sandbox, and I figured any tests that relied on the internet may not be supported. I know this is the case with `nixosTests`. Any chance I have something misconfigured? Or the sandboxing is setup differently between `aarch64-darwin` and `x86_64-linux`?


Derivations don't have network access so the fetching of the go module fails. Any tests that require network access will therefor usually be skipped. Your initial PR was fine in my opinion and shouldn't have been closed.
