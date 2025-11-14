From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Fri, 14 Nov 2025 03:22:15 +0000
Message-ID: <461159.c3530653453@nixpkgs.nixlore.dev>
In-Reply-To: <461159@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159#issuecomment-3530653453
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azey7f maybe also search for enabled hugepages in `boot.kernelParams`? they are usually configured as "default_hugepagesz=2M hugepagesz=2M hugepages=1024 hugepagesz=1G hugepages=32", so it makes sense to search for "hugepages="
