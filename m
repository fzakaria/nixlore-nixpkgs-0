From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Fri, 07 Aug 2026 13:55:10 +0000
Message-ID: <542374.c5217949310@nixpkgs.nixlore.dev>
In-Reply-To: <542374@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#issuecomment-5217949310
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtrrll I pushed another commit to your branch, I found an issue with how I propoesd to do deprecations, `machine.sleep(10)` was brokne before.

Last commit should fix all cases. Please take a look, then I'd say it's good to go.
