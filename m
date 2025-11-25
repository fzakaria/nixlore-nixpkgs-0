From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: fix regression when used with TCP sockets
Date: Tue, 25 Nov 2025 10:04:17 +0000
Message-ID: <464614.c3574805102@nixpkgs.nixlore.dev>
In-Reply-To: <464614@nixpkgs.nixlore.dev>
References: <464614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464614#issuecomment-3574805102
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more I think about this, I think it would be good to offer users to deactivate socket activation if they want more than one tcp listen address. That's already exhausted e.g. by listening on LO IPv4 + IPv6.
