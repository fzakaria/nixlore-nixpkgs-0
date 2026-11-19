From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emsutil: 0.8.3-unstable-2026-08-03 -> 1.1.6-unstable-2026-11-18
Date: Thu, 19 Nov 2026 17:48:37 +0000
Message-ID: <590213.c7017264217@nixpkgs.nixlore.dev>
In-Reply-To: <590213@nixpkgs.nixlore.dev>
References: <590213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590213#issuecomment-7017264217
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emerge 2.8.9 does not work with emsutil 1.1.6 once relaxed. There were several breaking changes in emsutil >1.0.0 and it is only compatible with emerge >3.0.0.

This PR should be drafted (to prevent nixpkgs-update to keep opening it) and we should update it in #589464.
