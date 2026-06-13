From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vuetorrent: 2.33.0 -> 2.34.0
Date: Sat, 13 Jun 2026 20:35:06 +0000
Message-ID: <531466.c4699716893@nixpkgs.nixlore.dev>
In-Reply-To: <531466@nixpkgs.nixlore.dev>
References: <531466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531466#issuecomment-4699716893
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs backporting, because the qBittorrent version used in 26.05 also requires the parameter `shareLimitAction`, which is used in qBittorrent 5.2.0+ (which 26.05 has).

@andresilva up for merging this? :)
