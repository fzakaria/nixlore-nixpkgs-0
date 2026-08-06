From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linphonePackages.linphone-desktop: 6.1.0 -> 6.2.0
Date: Thu, 06 Aug 2026 18:17:13 +0000
Message-ID: <549923.c5208133950@nixpkgs.nixlore.dev>
In-Reply-To: <549923@nixpkgs.nixlore.dev>
References: <549923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549923#issuecomment-5208133950
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's either their fork, a custom 2.x pin, or a patch to liblinphone itself to make it work with the new API (like in https://github.com/NixOS/nixpkgs/pull/548789 ). The latter being more susceptible to breakage & incompatibilities over time.
