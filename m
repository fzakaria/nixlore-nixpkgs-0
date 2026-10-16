From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.{tsme-test,acer-wmi-battery,msi-ec,mbp2018-bridge-drv}: restrict to x86
Date: Fri, 16 Oct 2026 11:14:15 +0000
Message-ID: <565822.r5547022217@nixpkgs.nixlore.dev>
In-Reply-To: <565822@nixpkgs.nixlore.dev>
References: <565822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565822#pullrequestreview-5547022217
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! mbp2018-bridge-drv doesn't build correctly on x86 since 2023, so please consider marking it as broken, a separate PR like mentioned should be fine. Feel free to ping me if you decide to do that.

Reviewed-by: iedame <iedame@users.noreply.github.com>
