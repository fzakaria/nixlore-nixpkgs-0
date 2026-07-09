From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Thu, 09 Jul 2026 14:05:26 +0000
Message-ID: <530006.c4925869952@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#issuecomment-4925869952
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my view this approach seems lgtm. I have myself tried a different approach but ended up requiring a nix-plugin.

Right now i cannot imagine a third solution. So this seems like the only viable way; If introspection is desired.
