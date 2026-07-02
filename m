From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 3.2.9 -> 3.3.6
Date: Thu, 02 Jul 2026 13:54:29 +0000
Message-ID: <537169.rc3513589118@nixpkgs.nixlore.dev>
In-Reply-To: <537169.r4618119688@nixpkgs.nixlore.dev>
References: <537169@nixpkgs.nixlore.dev> <537169.r4618119688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537169#discussion_r3513589118
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vue-language-server/update.sh b/pkgs/by-name/vu/vue-language-server/update.sh

This should be fixed after upstream generates a lock file with an up to date pnpm. For this one time patch I don't think we should add a long update script (and this update script doing a lot more than it should).
