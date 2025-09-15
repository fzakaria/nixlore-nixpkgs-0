From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Reverse order of allowed address families
Date: Mon, 15 Sep 2025 19:19:53 +0000
Message-ID: <441983.c3293580190@nixpkgs.nixlore.dev>
In-Reply-To: <441983@nixpkgs.nixlore.dev>
References: <441983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441983#issuecomment-3293580190
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think Murmur will implement support for unix sockets, because there is no point in it. Then you would have to use something else as a proxy for tunneling the connections. Or only local clients would be able to connect, which doesn't make sense for a voip server.
