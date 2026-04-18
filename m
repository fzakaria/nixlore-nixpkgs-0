From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Sat, 18 Apr 2026 17:27:51 +0000
Message-ID: <511070.c4274218234@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#issuecomment-4274218234
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that this was added to the Nixpkgs security review board. Another argument for using GNU libiconv over Apple’s libiconv is is that fixes for any vulnerabilities or issues found in the latter will only become available once Apple does a new code drop, which typically happens a few weeks to a month after the OS update is released.
