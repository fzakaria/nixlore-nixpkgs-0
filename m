From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.27.3 -> 1.28.0
Date: Wed, 01 Jul 2026 02:45:47 +0000
Message-ID: <537159.c4849803725@nixpkgs.nixlore.dev>
In-Reply-To: <537159@nixpkgs.nixlore.dev>
References: <537159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537159#issuecomment-4849803725
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling sandbox mode and setting `env.NODE_EXTRA_CA_CERTS` seems fixed the darwin build.
I'll send it in another PR.
