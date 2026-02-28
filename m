From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/build-vm: missing store path in result
Date: Sat, 28 Feb 2026 15:27:15 +0000
Message-ID: <495214.c3977308681@nixpkgs.nixlore.dev>
In-Reply-To: <495214@nixpkgs.nixlore.dev>
References: <495214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495214#issuecomment-3977308681
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be fixed by... deleting its state disk image from current working dir...? the nixos.qcow2 in the nix store *still* doesnt exist but it boots now (at the loss of my test data)

Why is this disk image referenced at all if it never exists and doesnt seem to be used?
