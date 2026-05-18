From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: better cudaCapability selection
Date: Mon, 18 May 2026 14:10:49 +0000
Message-ID: <516450.c4478523525@nixpkgs.nixlore.dev>
In-Reply-To: <516450@nixpkgs.nixlore.dev>
References: <516450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516450#issuecomment-4478523525
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it to be the lowest, non `a` (device specific) cuda capability of the list.
WDYT @ConnorBaker ?

Note: the issue mentionned in https://github.com/NixOS/nixpkgs/pull/516450#issuecomment-4424166421 is a driver incompatibility and is not related to the targeted compute capability.
