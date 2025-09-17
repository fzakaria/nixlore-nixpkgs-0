From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] darwin: installBinaryPackage Add install darwin binary tests
Date: Wed, 17 Sep 2025 20:41:22 +0000
Message-ID: <441396.c3304502462@nixpkgs.nixlore.dev>
In-Reply-To: <441396@nixpkgs.nixlore.dev>
References: <441396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441396#issuecomment-3304502462
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh what do you think about this? As far as I can tell this is a much simpler way to test this, builds natively on darwin and doesn't require any linux VMs to execute.

Also the zip based test fails, as far as I can tell because the sourceRoot cannot be reset to '' (empty string) from the derivation.

What do you think? Perhaps with `darwin.fetchDMG` we may be able to simplify this even more?
