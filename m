From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 31.1.0 -> 31.1.1
Date: Fri, 18 Jul 2025 20:06:28 +0000
Message-ID: <426305.c3090592862@nixpkgs.nixlore.dev>
In-Reply-To: <426305@nixpkgs.nixlore.dev>
References: <426305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426305#issuecomment-3090592862
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this PR _fixes_ obs-studio-plugins.obs-vaapi. The two failing packages in the report were already failing to build:

https://hydra.nixos.org/search?query=obs-aitum-multistream
https://hydra.nixos.org/search?query=obs-vertical-canvas
