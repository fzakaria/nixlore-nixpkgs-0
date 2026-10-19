From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2-proxy: add trustedProxyIP option and warning when it is not set in combination with reverseProxy
Date: Mon, 19 Oct 2026 11:33:17 +0000
Message-ID: <518211.c6266226154@nixpkgs.nixlore.dev>
In-Reply-To: <518211@nixpkgs.nixlore.dev>
References: <518211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518211#issuecomment-6266226154
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just discovered, the warning also triggers when when `extraConfig.trusted-proxy-ip` has been set instead of `trustedProxyIP`.
