From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: wait until network is up
Date: Wed, 03 Dec 2025 13:18:17 +0000
Message-ID: <449541.c3606817777@nixpkgs.nixlore.dev>
In-Reply-To: <449541@nixpkgs.nixlore.dev>
References: <449541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449541#issuecomment-3606817777
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we may need a bit more discussion on whether it's a good idea to require network connection for all use cases.

My two cents are that the use cases almost always involve connecting to the network, but it could be incomplete.
