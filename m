From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: enable tests
Date: Tue, 24 Nov 2026 11:23:31 +0000
Message-ID: <592215.r6038321199@nixpkgs.nixlore.dev>
In-Reply-To: <592215@nixpkgs.nixlore.dev>
References: <592215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592215#pullrequestreview-6038321199
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building in debug mode with `--print-errorlogs` meson check flag reveals `pam_start` fails in most tests, likely in `_pam_init_handlers`. I have yet to investigate this, but i'd like to enable some more checks if possible.

I also think the slow test should be enabled. It is 12 seconds, its not that bad.
