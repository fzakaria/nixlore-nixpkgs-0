From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Sat, 28 Mar 2026 07:09:56 +0000
Message-ID: <496822.c4147485349@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4147485349
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So according to the [numpy issue I made](https://github.com/numpy/numpy/issues/31073), we can't simply set `cpu-baseline=none`, because it would cause numpy to create only one code path for old CPUs, and none for younger CPUs.
