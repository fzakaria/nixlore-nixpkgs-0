From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 7.2-rc7 -> 7.3-rc1
Date: Mon, 31 Aug 2026 09:48:31 +0000
Message-ID: <558246.c5476635188@nixpkgs.nixlore.dev>
In-Reply-To: <558246@nixpkgs.nixlore.dev>
References: <558246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558246#issuecomment-5476635188
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped `AMD_PMF_UTIL_SUPPORT` because it fails to build in 7.3-rc1 unless `AMD_PMF_DEBUG` is also on. 

`util.c` calls a function that `spc.c` only defines under debug. 

Full build passes with the remaining options.
