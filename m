From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/netbird: exit node broken, when `clients.*.hardened = true;`
Date: Sat, 04 Apr 2026 11:55:51 +0000
Message-ID: <506156.c4187004500@nixpkgs.nixlore.dev>
In-Reply-To: <506156@nixpkgs.nixlore.dev>
References: <506156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506156#issuecomment-4187004500
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might also be breaking netbird dns? Not sure about that, but it was broken before I merged my configuration changes from another device where hardening was disabled and it works after merge+rebuild.
