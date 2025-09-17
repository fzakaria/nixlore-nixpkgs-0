From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add units for capsule support
Date: Wed, 17 Sep 2025 20:07:12 +0000
Message-ID: <443510.c3304413626@nixpkgs.nixlore.dev>
In-Reply-To: <443510@nixpkgs.nixlore.dev>
References: <443510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443510#issuecomment-3304413626
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, Ofborg seems to be broken.

Added a NixOS test that checks a few interactions with capsules: imperative user services, declarative user services, running an interactive shell in a pty and using the capsule's home directory.
