From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: EFI_VARS_PSTORE=y
Date: Tue, 14 Apr 2026 09:33:31 +0000
Message-ID: <499077.c4242848176@nixpkgs.nixlore.dev>
In-Reply-To: <499077@nixpkgs.nixlore.dev>
References: <499077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499077#issuecomment-4242848176
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that EFI_VARS_PSTORE cannot be set to YES on loongarch64-linux. I will open a PR to drop it on that platform.
