From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha: 2.3.18 -> 2.4.1; nezha-agent: 2.3.5 -> 2.4.0
Date: Fri, 23 Oct 2026 03:51:57 +0000
Message-ID: <577510.c6356948422@nixpkgs.nixlore.dev>
In-Reply-To: <577510@nixpkgs.nixlore.dev>
References: <577510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577510#issuecomment-6356948422
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the darwin failure relevant?

The failure is caused by `os/user.Current()`, which cannot resolve the nix sandbox user. I’ll skip that on darwin.
