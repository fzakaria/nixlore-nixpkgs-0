From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Fri, 05 Dec 2025 15:49:52 +0000
Message-ID: <458358.r3545339332@nixpkgs.nixlore.dev>
In-Reply-To: <458358@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#pullrequestreview-3545339332
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The patch is now very small and given the new very constraint version range, if we actually fall behind updating this, it will just fall out of the nixpkgs automatically because no kernel would support this anymore. I think this is the best outcome as it just creates 4 builds in total (2 per architecture)

Reviewed-by: Mic92 <Mic92@users.noreply.github.com>
