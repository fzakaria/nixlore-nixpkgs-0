From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sat, 22 Aug 2026 13:33:17 +0000
Message-ID: <548099.r5000274239@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#pullrequestreview-5000274239
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay to me, built on aarch64-linux and seems to work fine in principle. The only thing I noticed is, it does not run natively under Wayland and thus appears blurry with fractional scaling. This would be great to get fixed.

It would also be nice to get darwin support as well in a follow up PR, but doesn't have to block this one from getting merged IMO.
