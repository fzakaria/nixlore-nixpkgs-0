From: "sebschmi" <sebschmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Mon, 09 Mar 2026 09:56:10 +0000
Message-ID: <496822.c4022547018@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4022547018
X-GitHub-Login: sebschmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked [here](https://stackoverflow.com/questions/79903777/if-i-build-numpy-with-dcpu-baseline-none-will-it-still-generate-optimised) if we can safely set `cpu-baseline` to `none` for all of NixOS. If that is possible, then we could just do that, and support all kinds of CPUs without having to worry about slowing things down for newer CPUs.
