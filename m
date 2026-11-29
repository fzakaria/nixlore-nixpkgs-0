From: "thadguidry" <thadguidry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] VM tests for Archlinux
Date: Sun, 29 Nov 2026 09:07:05 +0000
Message-ID: <589203.c7253547867@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203#issuecomment-7253547867
X-GitHub-Login: thadguidry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be better or worse, if we switched to Incus (the fork of LXD) which can manage VMs and Containers in a more secure, feature rich way?  Networking, Devices, Storage, etc. become easier to provision across VMs and Containers and could then later pull in Services.

Incus (LXD) removes the pain of mapping and config if you take a look. Easy command structure thats perfect to be wrapped if need be.

The other thing I'm thinking, is that by using Incus it might help towards better integration with Docker.sbx as it matures.

Thoughts?
