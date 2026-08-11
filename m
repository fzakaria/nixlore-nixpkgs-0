From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tmpfiles: add provision.conf
Date: Tue, 11 Aug 2026 08:48:15 +0000
Message-ID: <543333.c5250987165@nixpkgs.nixlore.dev>
In-Reply-To: <543333@nixpkgs.nixlore.dev>
References: <543333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543333#issuecomment-5250987165
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back when I added support for ssh-generator I think there was some discussion to not use provision.conf for that, so we also can remove this afaik, since provision.conf already does this: https://github.com/NixOS/nixpkgs/blob/20ce1725d5d5c23eda3747d884f09ada4a546e57/nixos/modules/services/networking/ssh/sshd.nix#L784-L802
