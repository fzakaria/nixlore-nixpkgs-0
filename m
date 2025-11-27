From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36
Date: Thu, 27 Nov 2025 14:13:12 +0000
Message-ID: <456509.c3586084162@nixpkgs.nixlore.dev>
In-Reply-To: <456509@nixpkgs.nixlore.dev>
References: <456509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456509#issuecomment-3586084162
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only noticed this package because it's a dependency of nfs-utils which is being pulled in by zfs support in the minimal installer ISO, which ends up blocking building that from source. 

(nice, that's also essentially how I arrived at this issue, https://reproducible.nixos.org/)

> This patch would be a short-term way to get that building for the upcoming 25.11 release without having to make and review changes to the 8 packages currently depending on tcp_wrappers

That was my thought as well.

I also noticed nfs-utils builds just fine without tcp-wrappers - I'm not sure what the functional impact would be. Sadly the nfs-utils package is also unmaintained, however...
