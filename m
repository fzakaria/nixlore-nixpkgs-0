From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Fri, 19 Sep 2025 08:00:22 +0000
Message-ID: <440943.c3311076769@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3311076769
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be shocked if anyone relied on the merging of fields that accept single addresses.

If you mean type merging. I wouldnt be suprised.
Its quite common i think. Less for primitives maybe. (I dont have numbers) 

Type merging happens when an option is logically duplicate. This can happen on accident i.e. If you import something twice somehow or on purpose to extend a type in a downstream usage. 

Most types implement binOp to handle collisions gracefully
