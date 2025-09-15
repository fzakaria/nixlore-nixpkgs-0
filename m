From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bitsandbytes: 0.47.0 -> 0.48.1, support rocm
Date: Mon, 15 Sep 2025 18:59:54 +0000
Message-ID: <443210.c3293517199@nixpkgs.nixlore.dev>
In-Reply-To: <443210@nixpkgs.nixlore.dev>
References: <443210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443210#issuecomment-3293517199
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe needs an assert that cudaSupport and rocmSupport are exclusive? 🤷

Could copy what torch does to mark broken. Not sure it's really needed since this depends on torch and in most cases you'll see the error that torch can't build for CUDA and ROCm at the same time.
