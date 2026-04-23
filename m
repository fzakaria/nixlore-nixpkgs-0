From: "TesseractCat" <TesseractCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Thu, 23 Apr 2026 23:52:58 +0000
Message-ID: <506626.c4309225355@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-4309225355
X-GitHub-Login: TesseractCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like CachyOS just sets config to auto for powersave and balanced, leaves it off for performance, and otherwise doesn't change the config: https://github.com/CachyOS/intel-lpmd/commit/9c8739cd4ae946e756889c4440ea1aa3528b72c1.
