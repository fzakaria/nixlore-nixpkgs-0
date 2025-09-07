From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Sun, 07 Sep 2025 15:09:24 +0000
Message-ID: <440943.c3263840479@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3263840479
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant: https://discourse.nixos.org/t/showcase-nixpkgs-network-library/48897


i really like the idea, this would be very nice for modules options like `bind` or `listen`. since this involves a library change, it'd better to split this into two parts as specified here (one for lib type addition and another one for network interfaces): https://github.com/NixOS/nixpkgs/tree/master/lib#pr-guidelines
