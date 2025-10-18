From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer{7,8}: force xorg display mode
Date: Sat, 18 Oct 2025 11:17:47 +0000
Message-ID: <452755.c3418262044@nixpkgs.nixlore.dev>
In-Reply-To: <452755@nixpkgs.nixlore.dev>
References: <452755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452755#issuecomment-3418262044
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting. I wonder if packet tracer should be tagged with `knownVulnerabilities`

Yeah, that sounds the correct way of handling this inside nixpkgs. I don't think there are actual risk associated with those CVEs, because Packet Tracer is a simulation program, the virtual PCs with web browsers access content on the simulated network, etc.
