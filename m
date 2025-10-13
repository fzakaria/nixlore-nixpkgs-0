From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add 'index' to module.args of listOf submodule
Date: Mon, 13 Oct 2025 15:39:24 +0000
Message-ID: <445774.c3398038750@nixpkgs.nixlore.dev>
In-Reply-To: <445774@nixpkgs.nixlore.dev>
References: <445774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445774#issuecomment-3398038750
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes i also fear this has performance problems; obviously due to the list concatenation. 
I couldn't find a better way yet to keep an incrementing counter. I discussed this feature with @Lassulus for usage in disko, but currently a local workaround needs to be maintained.
