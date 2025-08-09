From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add WorkingDirectory
Date: Sat, 09 Aug 2025 09:52:29 +0000
Message-ID: <432214.c3170556781@nixpkgs.nixlore.dev>
In-Reply-To: <432214@nixpkgs.nixlore.dev>
References: <432214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432214#issuecomment-3170556781
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please explain in the commit description why this is important. (Plugins)

I forgor, this is needed since Traefik is often used in docker stacks for larger projects. When installing plugins they will install to WorkingDirectory, which defaults to `/`
