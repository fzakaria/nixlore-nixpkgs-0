From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorscan: execute popcnt instruction on machine not supporting it.
Date: Fri, 20 Nov 2026 22:25:47 +0000
Message-ID: <590951.c7052104130@nixpkgs.nixlore.dev>
In-Reply-To: <590951@nixpkgs.nixlore.dev>
References: <590951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590951#issuecomment-7052104130
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pinsrq also does not seems to be handled by SIMDe. I’m starting to think SIMDe is only meant for improved compatibility with ARM. I’ll go the ugly patch route, and pin an hyperscan from a previous nixpkgs release for now.
