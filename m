From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 16 Aug 2026 06:40:45 +0000
Message-ID: <552103.c5306159281@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-5306159281
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rajil
> Some DNS providers use API key + Secret Key. In the PR example only the secret `secrets.stalwart-cloudflare-api-token.path` is specified. Can we have both `secrets.stalwart-porkbun-api-key.path` and `secrets.stalwart-porkbun-secret-key.path` ?

That is for Stalwart to figure out, this PR lets you write any valid configuration. As it turns out, they do support Porkbun and the variant indeed has fields `apiKey` and `secretApiKey` (<https://stalw.art/docs/ref/object/dns-server/#type-porkbun>).
