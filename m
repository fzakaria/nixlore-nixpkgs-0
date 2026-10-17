From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: drop fortify from device code
Date: Sat, 17 Oct 2026 09:22:57 +0000
Message-ID: <575156.c6232244433@nixpkgs.nixlore.dev>
In-Reply-To: <575156@nixpkgs.nixlore.dev>
References: <575156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575156#issuecomment-6232244433
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-Xsycl-target-frontend` failed with more than one `-fsycl-targets`, so I force-pushed a switch to `-Xarch_device`. It also covers OpenMP offload now.
