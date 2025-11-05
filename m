From: "nagyv" <nagyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teleprompter: Fails with AttributeError: module 'locale' has no attribute 'bindtextdomain' on MacOS
Date: Wed, 05 Nov 2025 10:37:11 +0000
Message-ID: <458783.c3490433394@nixpkgs.nixlore.dev>
In-Reply-To: <458783@nixpkgs.nixlore.dev>
References: <458783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458783#issuecomment-3490433394
X-GitHub-Login: nagyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue can be reproduced on the unstable channel too with `nix-shell -I nixpkgs=channel:nixos-unstable -p teleprompter`
