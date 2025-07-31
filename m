From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 11:42:03 +0000
Message-ID: <429715.r3075058062@nixpkgs.nixlore.dev>
In-Reply-To: <429715@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#pullrequestreview-3075058062
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> having the package in a (shell) environment will make the lsfg vulkan layer available. alternatively you could try testing using `LD_PRELOAD=result/lib/liblsfg-vk.so vkcube` after building it (assuming lossless scaling is installed in the default location)

Awesome. Working well for me. Thanks for packaging this! Do you plan on adding a module like the one in your flake?

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
