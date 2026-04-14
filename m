From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix loongarch64-linux build
Date: Tue, 14 Apr 2026 12:00:15 +0000
Message-ID: <509871.c4243692757@nixpkgs.nixlore.dev>
In-Reply-To: <509871@nixpkgs.nixlore.dev>
References: <509871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509871#issuecomment-4243692757
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprisingly, `CONFIG_PSTORE=y` has no effect. Could this be because `EFI_VARS_PSTORE` is configured way earlier than `PSTORE` (based on what I see on an x86_64-linux machine)?
