From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Cosmic stable 1.9.0
Date: Sun, 27 Sep 2026 00:28:36 +0000
Message-ID: <566696.c5851270550@nixpkgs.nixlore.dev>
In-Reply-To: <566696@nixpkgs.nixlore.dev>
References: <566696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566696#issuecomment-5851270550
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gg-plato If you only enabled the overlay but did not add cosmic-osk to environment.systemPackages, then it's normal. The overlay only updates the packages, it doesn't update the cosmic module which enables the new packages
