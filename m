From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda: 12.x -> 13
Date: Thu, 28 Aug 2025 17:44:14 +0000
Message-ID: <437943.c3234398383@nixpkgs.nixlore.dev>
In-Reply-To: <437943@nixpkgs.nixlore.dev>
References: <437943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437943#issuecomment-3234398383
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `crt/host_config.h` can't be found, because it's located in `cuda_crt` now (in 13.0.0).

Any idea how to about exposing that include path to `cuda_cudart`?
