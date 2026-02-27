From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: fix VA-API feature flags renamed in Chromium 131+
Date: Fri, 27 Feb 2026 03:46:59 +0000
Message-ID: <494386.r3864702517@nixpkgs.nixlore.dev>
In-Reply-To: <494386@nixpkgs.nixlore.dev>
References: <494386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494386#pullrequestreview-3864702517
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This patch looks correct to me. On my system, Brave reports no hardware-accelerated video encoding normally, but does report supporting it with this patch applied.
Video decoding appears to be supported in all cases on my system.

Reviewed-by: buckley310 <buckley310@users.noreply.github.com>
