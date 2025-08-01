From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iso-image: ensure `boot.loader.grub.enable` is disabled by default
Date: Fri, 01 Aug 2025 06:15:33 +0000
Message-ID: <430027.c3142660534@nixpkgs.nixlore.dev>
In-Reply-To: <430027@nixpkgs.nixlore.dev>
References: <430027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430027#issuecomment-3142660534
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkImageMediaOverride` has a priority of 60 and `mkForce` has a priority of 50, so I think `mkForce` should have a higher priority than `mkImageMediaOverride`
