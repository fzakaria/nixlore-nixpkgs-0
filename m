From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tayga: fix for Linux >= 7.3.3
Date: Mon, 09 Nov 2026 14:36:23 +0000
Message-ID: <584225.r5827394928@nixpkgs.nixlore.dev>
In-Reply-To: <584225@nixpkgs.nixlore.dev>
References: <584225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584225#pullrequestreview-5827394928
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes to `networking.interfaces` looks good. I tested with:

- [x] `nixosTests.networking.scripted.virtual`
- [x] `nixosTests.networking.networkd.virtual`
- [x] `nixosTests.tayga`

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
