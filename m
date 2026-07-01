From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix systemd-boot assertion issue introducted in #535309
Date: Wed, 01 Jul 2026 17:24:14 +0000
Message-ID: <537505.c4858305635@nixpkgs.nixlore.dev>
In-Reply-To: <537505@nixpkgs.nixlore.dev>
References: <537505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537505#issuecomment-4858305635
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So uh, here's an idea. Why don't we just delete `features`? There's three usages, two of them are sanity checks for things that are arguably not even that insane to want (sd-boot can even boot non-efistub kernels, _technically_, and 32-bit userspace can be valuable even without a 32-bit kernel (emulation and such)), take those away and the mechanism becomes very silly. CC @NixOS/linux-kernel
