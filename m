From: "JPHutchins" <JPHutchins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Tue, 19 May 2026 23:32:32 +0000
Message-ID: <520696.c4493064401@nixpkgs.nixlore.dev>
In-Reply-To: <520696@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696#issuecomment-4493064401
X-GitHub-Login: JPHutchins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a breaking change. Serial and BLE dependencies are now optional. We're seeing more usage on embedded Linux, so I recommend that the nix package not force users to bring in transport dependencies that they don't need.

https://github.com/intercreate/smpclient/releases/tag/7.0.0
