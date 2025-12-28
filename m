From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Separate new_feature_branch from latest tag
Date: Sun, 28 Dec 2025 18:45:23 +0000
Message-ID: <474802.c3694954935@nixpkgs.nixlore.dev>
In-Reply-To: <474802@nixpkgs.nixlore.dev>
References: <474802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474802#issuecomment-3694954935
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These overrides are based on this image from nvidia:
https://docs.nvidia.com/datacenter/tesla/drivers/_images/driver-branches-overview.png

The problem is that without this override it will quite often be the case that the `latest` driver will not build on newer kernels, since the current 'production' driver is newer and supercedes it.

I personally prefer the current setup since it minimizes the number of unsupported driver/kernel versions if you don't specifically pin a driver version. But I'm personally not affected by the choice.
