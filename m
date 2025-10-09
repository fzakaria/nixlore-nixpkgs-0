From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord-rpc: fix build with CMake 4; various: disable discord-rpc
Date: Thu, 09 Oct 2025 14:44:13 +0000
Message-ID: <449212.c3386196024@nixpkgs.nixlore.dev>
In-Reply-To: <449212@nixpkgs.nixlore.dev>
References: <449212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449212#issuecomment-3386196024
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't get why we disable discord-rpc in all those packages. Just because it is unmaintained?

Yep, I'd rather avoid unmaintained optional dependencies and drop the `discord-rpc` the next time it breaks.
