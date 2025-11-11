From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: boost187 -> boost189
Date: Tue, 11 Nov 2025 10:14:31 +0000
Message-ID: <460515.c3516057372@nixpkgs.nixlore.dev>
In-Reply-To: <460515@nixpkgs.nixlore.dev>
References: <460515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460515#issuecomment-3516057372
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure why the bot asked me to review this, but given the number of rebuilds this would trigger, I'd personally be inclined to assume this is a breaking change until/unless proven otherwise, and therefore not merge it until `staging` has been unrestricted per #443568.

I don't have any actual authority here, though, and I get the impression I'm more risk averse when it comes to possible impact on releases than most Nixpkgs maintainers (blame working on telecoms software for 16 years…).
