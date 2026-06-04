From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/initrd: reject /dev/root in fileSystems by default
Date: Thu, 04 Jun 2026 16:35:00 +0000
Message-ID: <526820.c4624184452@nixpkgs.nixlore.dev>
In-Reply-To: <526820@nixpkgs.nixlore.dev>
References: <526820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526820#issuecomment-4624184452
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur I understand. I wouldn't want someone's remote machine to enter a state where it won't boot due to this, requiring physical access, so I thought such a guard was justified. Would you mind please explaining a little more in depth how you think that this assertion is too eager?
