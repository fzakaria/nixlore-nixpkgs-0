From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Sun, 05 Apr 2026 08:16:23 +0000
Message-ID: <506626.c4188513798@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-4188513798
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated:

- Added missing attribution for @Frontear 

Some thoughts on remaining work:

- Testing: I am not sure if this runs on non-Intel CPUs, or if there is a trivial way to verify what this program does.
- Config generation: current PR should be mostly compatible with the old PR, but I removed the code for two reasons: Firstly, it seems the options are not so well-documented, whatever abstraction we create will be fragile and unreliable. Secondly, if the default config covers most consumer SKUs (especially considering this comes directly from Intel) them there isn't actual need to override the config.
