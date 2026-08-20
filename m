From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: fix build against Linux 7.2
Date: Thu, 20 Aug 2026 11:13:59 +0000
Message-ID: <554254.c5355103351@nixpkgs.nixlore.dev>
In-Reply-To: <554254@nixpkgs.nixlore.dev>
References: <554254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554254#issuecomment-5355103351
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please also set `broken = kernel.kernelAtLeast "7.2";` on ena driver itself 

otherwise lgtm
