From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: Add option to setup extra domains
Date: Thu, 08 Oct 2026 21:23:43 +0000
Message-ID: <557182.c6069325145@nixpkgs.nixlore.dev>
In-Reply-To: <557182@nixpkgs.nixlore.dev>
References: <557182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557182#issuecomment-6069325145
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@supersandro2000 I've updated the PR to achieve what I believe you asked for. I think it makes more sense this way too :)

I've also enabled `recommendedProxySettings` on two nginx locations to make nginx properly pass the host header upstream. The module worked before this change because paperless by default had allowed_hosts set to `*`, but this wasn't ideal.
