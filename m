From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: fix regression when used with TCP sockets
Date: Tue, 25 Nov 2025 12:18:43 +0000
Message-ID: <464614.c3575381098@nixpkgs.nixlore.dev>
In-Reply-To: <464614@nixpkgs.nixlore.dev>
References: <464614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464614#issuecomment-3575381098
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think of an option that is mentioned in the assertion. It should also mention that when enabling the option there is no guarantee anymore that clamav is actually up when the service is started.
