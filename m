From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable CDEV and NOIOMMU for VFIO
Date: Fri, 24 Oct 2025 06:55:49 +0000
Message-ID: <452951.c3441383576@nixpkgs.nixlore.dev>
In-Reply-To: <452951@nixpkgs.nixlore.dev>
References: <452951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452951#issuecomment-3441383576
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've seen that too and since then I have trust issues with that (though I only noticed because I was literally having a build error in front of me claiming the option didn't exist when trying to build kernels <6.6 which... helped :D)

For instance, in https://elixir.bootlin.com/linux/v4.14.327/A/ident/CONFIG_VFIO_DEVICE_CDEV the identifier doesn't exist whereas it does since https://elixir.bootlin.com/linux/v6.6-rc1/A/ident/CONFIG_VFIO_DEVICE_CDEV
