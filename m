From: "yawkat" <yawkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik-outposts: 2025.10.1 -> 2025.12.4
Date: Sat, 30 May 2026 06:57:51 +0000
Message-ID: <490694.c4582016919@nixpkgs.nixlore.dev>
In-Reply-To: <490694@nixpkgs.nixlore.dev>
References: <490694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490694#issuecomment-4582016919
X-GitHub-Login: yawkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade apparently has [a migration issue](https://github.com/goauthentik/authentik/issues/19616). The workaround given there is to first upgrade to 2025.12.0 and then to later versions. I've vibe-coded a derivation for 2025.12.0 which works well enough to get through the migration: https://gist.github.com/yawkat/31689b2ddc5ed97b5135ef5053b98b18
