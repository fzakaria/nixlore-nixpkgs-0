From: "THS-on" <THS-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable CDEV and NOIOMMU for VFIO
Date: Fri, 24 Oct 2025 05:58:15 +0000
Message-ID: <452951.c3441193325@nixpkgs.nixlore.dev>
In-Reply-To: <452951@nixpkgs.nixlore.dev>
References: <452951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452951#issuecomment-3441193325
X-GitHub-Login: THS-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thanks for catching that. Its interesting as CONFIG_VFIO_NOIOMMU was introduced in 3.10 and CONFIG_VFIO_DEVICE_CDEV around 4.14.

- https://www.kernelconfig.io/config_vfio_noiommu
- https://www.kernelconfig.io/CONFIG_VFIO_DEVICE_CDEV
