From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec-firewall-bouncer: init module
Date: Sat, 27 Sep 2025 15:45:29 +0000
Message-ID: <446106.c3341871177@nixpkgs.nixlore.dev>
In-Reply-To: <446106@nixpkgs.nixlore.dev>
References: <446106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446106#issuecomment-3341871177
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, the bouncer could be automatically registered to the locally running `crowdsec` service in a similar way as the `crowdsec-setup` of the `crowdsec` module.
-> This could also potentially allow adding module tests as it would no longer require manual intervention

Converting the PR to draft while I'm working on this
