From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: drop `/dev/net/tun` requirement for vm <-> container communication
Date: Sun, 21 Jun 2026 15:32:34 +0000
Message-ID: <512268.c4762444787@nixpkgs.nixlore.dev>
In-Reply-To: <512268@nixpkgs.nixlore.dev>
References: <512268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512268#issuecomment-4762444787
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything you say totally makes sense, @Ma27. This was a "is it possible?" question I couldn't let go of. 

> that might be a vector to escape the sandbox in general

I've been waiting to reach out to the vde folks until I can give them some sort of explanation about the risks associated with `/dev/net/tun`. @Ma27, are you able to write something up (or point me to someone who can)?
