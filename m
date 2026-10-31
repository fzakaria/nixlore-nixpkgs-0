From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esphome: 2026.9.1 -> 2026.10.1
Date: Sat, 31 Oct 2026 15:47:17 +0000
Message-ID: <581242.c6545606763@nixpkgs.nixlore.dev>
In-Reply-To: <581242@nixpkgs.nixlore.dev>
References: <581242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581242#issuecomment-6545606763
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why it failed in GHA, it builds fine on my mac

Probably a sandboxing issue. I'd suggest removing the offending test on Darwin.
