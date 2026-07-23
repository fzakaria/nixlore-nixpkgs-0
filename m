From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: drop gtk2 support
Date: Thu, 23 Jul 2026 10:05:34 +0000
Message-ID: <544677.c5057129981@nixpkgs.nixlore.dev>
In-Reply-To: <544677@nixpkgs.nixlore.dev>
References: <544677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544677#issuecomment-5057129981
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VirtualBox uses JDK for Java bindings:

https://github.com/NixOS/nixpkgs/blob/241313f4e8e508cb9b13278c2b0fa25b9ca27163/pkgs/applications/virtualization/virtualbox/default.nix#L168

I don't think Java bindings can concern AWT in any ways, let alone break without GTK2
