From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 16 Aug 2026 01:11:24 +0000
Message-ID: <552103.c5305083247@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-5305083247
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some DNS providers use API key + Secret Key. In the PR example only the secret `secrets.stalwart-cloudflare-api-token.path` is specified. Can we have both `secrets.stalwart-porkbun-api-key.path` and  `secrets.stalwart-porkbun-secret-key.path` ?
