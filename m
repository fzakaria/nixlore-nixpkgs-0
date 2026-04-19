From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Sun, 19 Apr 2026 02:06:33 +0000
Message-ID: <509216.c4274978940@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#issuecomment-4274978940
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bryango if you are capable of running a Nixpkgs-review it would be great, if not we can merge this as is I think. I tested tectonic itself on `aarch64-darwin` and I had to disable a certain test there.

Hey thank you so much! I am traveling so my reply is a bit slow... I will try to run nixpkgs-review again, last time I checked:
- tectonic builds fine
- texpresso fails to build on darwin due to https://github.com/NixOS/nixpkgs/pull/509216/changes#r3081433436 (a flag was dropped)

Also the comments of stephen-huan seems relevant (for texpresso).
