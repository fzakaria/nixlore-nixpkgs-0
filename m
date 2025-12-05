From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: allow using mDNS for adapters
Date: Fri, 05 Dec 2025 21:31:21 +0000
Message-ID: <468218.c3618666924@nixpkgs.nixlore.dev>
In-Reply-To: <468218@nixpkgs.nixlore.dev>
References: <468218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468218#issuecomment-3618666924
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have anything like a stack trace that we could follow up on?

The likely culprit is getifaddrs or similar :thinking:
