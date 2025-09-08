From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: fix by disabling autoPatchelfHook on darwin
Date: Mon, 08 Sep 2025 15:47:05 +0000
Message-ID: <441063.c3266917959@nixpkgs.nixlore.dev>
In-Reply-To: <441063@nixpkgs.nixlore.dev>
References: <441063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441063#issuecomment-3266917959
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It just needs to make the usage of `autoPatchelfHook` conditional on `stdenv.isLinux`; it was probably broken by #437985

Thanks for the tip! I was able to build it just fine.
