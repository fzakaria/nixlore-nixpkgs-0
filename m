From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/incus: networking.firewall.backend = nftables is not supported
Date: Mon, 01 Dec 2025 13:56:01 +0000
Message-ID: <466812.c3596687449@nixpkgs.nixlore.dev>
In-Reply-To: <466812@nixpkgs.nixlore.dev>
References: <466812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466812#issuecomment-3596687449
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling the best solution forward is to get rid of nftables.enable and rely only on backend option. Are other backends doing similar things?
