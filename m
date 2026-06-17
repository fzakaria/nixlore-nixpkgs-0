From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lubelogger: add listenAddress option
Date: Wed, 17 Jun 2026 11:55:55 +0000
Message-ID: <532599.c4729676547@nixpkgs.nixlore.dev>
In-Reply-To: <532599@nixpkgs.nixlore.dev>
References: <532599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532599#issuecomment-4729676547
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation for this environment variable is here: https://learn.microsoft.com/en-us/aspnet/core/fundamentals/servers/kestrel/endpoints?view=aspnetcore-10.0#configure-endpoints

This is a little surprising:
> Anything not recognized as a valid IP address or localhost is treated as a wildcard that binds to all IPv4 and IPv6 addresses.
