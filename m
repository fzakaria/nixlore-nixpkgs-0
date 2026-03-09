From: "sebschmi" <sebschmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Mon, 09 Mar 2026 19:10:48 +0000
Message-ID: <496822.c4026110666@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4026110666
X-GitHub-Login: sebschmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the [build script](https://github.com/numpy/numpy/blob/v2.4.3/meson_cpu/meson.build) with aid from the stackoverflow answer, I believe that setting `cpu-baseline` to `none` and `cpu-baseline-detect` to `disabled` should do the trick.
