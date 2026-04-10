From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: build from source on aarch64-darwin
Date: Fri, 10 Apr 2026 20:17:58 +0000
Message-ID: <444056.c4226505872@nixpkgs.nixlore.dev>
In-Reply-To: <444056@nixpkgs.nixlore.dev>
References: <444056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444056#issuecomment-4226505872
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure this is a strict improvement over the current situation, but the huge amount of patching can prove to be an equally huge maintenance burden. I have a proposal: only support source build on julia 1.12+, and ideally upstream the patches ASAP.

Why 1.12+:
> Almost everyone should be downloading and using the latest stable release of Julia. Great care is taken not to break compatibility with older Julia versions, so older code should continue to work with the latest stable Julia release.
> You should only be using the long-term support (LTS) version of Julia if you work at an organization where implementing or certifying upgrades is prohibitively expensive and there is no need for new language features or packages.
