From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Thu, 12 Mar 2026 17:31:53 +0000
Message-ID: <489526.c4048647453@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-4048647453
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually building on a Ubuntu 24.04 machine (for reasons), without any problems.
I rebased and squashed the commits. Happy to take some more nix improvements. When https://github.com/NixOS/nixpkgs/pull/494502 lands in master, we can also simplify the `getExe'` call.
I also ran the update script again, and it works just fine. librusty_v8 146.3.0 builds fine, deno 2.7.5 fails on tests, that matches the required new test skips in https://github.com/NixOS/nixpkgs/pull/497960.
