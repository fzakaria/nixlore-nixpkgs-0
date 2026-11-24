From: "thadguidry" <thadguidry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: drop `/dev/net/tun` requirement for vm <-> container communication
Date: Tue, 24 Nov 2026 04:47:43 +0000
Message-ID: <512268.c7122345327@nixpkgs.nixlore.dev>
In-Reply-To: <512268@nixpkgs.nixlore.dev>
References: <512268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512268#issuecomment-7122345327
X-GitHub-Login: thadguidry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jfly , On Fulltime Nix Podcast, I listened to your explanations and problems of having an easier abstraction than Nspawn can provide especially around hardware like Storage, Networking, GPUs.

I would like to see this effort  pivot to use Incus (the community fork of LXD). Which can manage VMs and Containers and a much easier configuration management.

Happy to work on this draft with you going forward to build a robust container/vm template system for building and testing NixOS and NixPkgs.
