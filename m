From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: embedded PDF does not render
Date: Mon, 15 Jun 2026 06:07:20 +0000
Message-ID: <531596.c4705035831@nixpkgs.nixlore.dev>
In-Reply-To: <531596@nixpkgs.nixlore.dev>
References: <531596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531596#issuecomment-4705035831
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the /run/opengl-driver impurity you either need to build a VM or use [nixGL](https://github.com/nix-community/nixgl) if you want to test a version that requires an incompatible Mesa version.
