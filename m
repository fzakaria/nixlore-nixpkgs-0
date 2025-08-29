From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: enable pie
Date: Fri, 29 Aug 2025 05:38:25 +0000
Message-ID: <437366.c3235786403@nixpkgs.nixlore.dev>
In-Reply-To: <437366@nixpkgs.nixlore.dev>
References: <437366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437366#issuecomment-3235786403
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke stdenv on aarch64-linux, even though you ticked that you've tested that?  Weird.
https://hydra.nixos.org/build/306119046
