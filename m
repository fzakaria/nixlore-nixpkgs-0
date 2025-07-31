From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 05:01:47 +0000
Message-ID: <429715.c3138568184@nixpkgs.nixlore.dev>
In-Reply-To: <429715@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#issuecomment-3138568184
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see the UI's [desktop file/icon](https://github.com/PancakeTAS/lsfg-vk/tree/develop/ui/rsc) isn't being installed.

should work now, thanks

> I still need to figure out how to get this working

having the package in a (shell) environment will make the lsfg vulkan layer available. alternatively you could try testing using ``LD_PRELOAD=result/lib/liblsfg-vk.so vkcube`` after building it (assuming lossless scaling is installed in the default location)
