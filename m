From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: skip gems in groups development and test
Date: Wed, 18 Nov 2026 14:20:14 +0000
Message-ID: <589651.c6981268893@nixpkgs.nixlore.dev>
In-Reply-To: <589651@nixpkgs.nixlore.dev>
References: <589651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589651#issuecomment-6981268893
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like we still need the allowlist, even given the optional markers.
i've now filed nix-community/bundix#127 to address the root cause of _that_ issue. 😩
