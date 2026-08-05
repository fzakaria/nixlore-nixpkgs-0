From: "uwu-420" <uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] kdePackages.plasma-login-manager: fix display reconnect recovery
Date: Wed, 05 Aug 2026 05:57:26 +0000
Message-ID: <549301.c5188130272@nixpkgs.nixlore.dev>
In-Reply-To: <549301@nixpkgs.nixlore.dev>
References: <549301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549301#issuecomment-5188130272
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, should have given more context. I actually tested this on a x86_64 machine where disconnecting and reconnecting the monitor while in the login screen broke Plasma Login Manager and those patches fixed it for me. But I let an AI agent make this PR on my dev machine, which is a Mac so it only checked `aarch64-linux` in the platforms list.

But I'd be fine with letting this PR sit for a while and see if others chime in and confirm.
