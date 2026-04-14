From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix loongarch64-linux build
Date: Tue, 14 Apr 2026 11:32:06 +0000
Message-ID: <509871.c4243536053@nixpkgs.nixlore.dev>
In-Reply-To: <509871@nixpkgs.nixlore.dev>
References: <509871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509871#issuecomment-4243536053
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we should probably set `CONFIG_PSTORE=y` unconditionally instead.
