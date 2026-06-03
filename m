From: "Ra77a3l3-jar" <Ra77a3l3-jar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steelix: add patch for correct grammar extensions on darwin
Date: Wed, 03 Jun 2026 18:46:31 +0000
Message-ID: <527139.c4615679513@nixpkgs.nixlore.dev>
In-Reply-To: <527139@nixpkgs.nixlore.dev>
References: <527139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527139#issuecomment-4615679513
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have no idea about themes but syntax highlighting definitely works already on NixOS for me using the latest `steelix` derivation from `master`. The issue this PR is solving is about syntax highlighting (or more specifically helix opening the grammar files) **on darwin**. Indeed on that architecture syntax highlighting **doesn't work** with the latest derivation from `master`.

I have a `fedora + nix` device where i have switched from helix to `steelix` and everything works just fine. However on my other devices with `nixos` and another `fedora + nix` with a clean install i find just the `grammar` folder and even if i copy from helix master fork the queries and themes over to the `~/.config/helix/runtime/` it still displays just white text.
