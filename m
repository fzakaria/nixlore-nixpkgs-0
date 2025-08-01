From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iso-image: ensure `boot.loader.grub.enable` is disabled by default
Date: Fri, 01 Aug 2025 04:55:00 +0000
Message-ID: <430027.c3142169838@nixpkgs.nixlore.dev>
In-Reply-To: <430027@nixpkgs.nixlore.dev>
References: <430027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430027#issuecomment-3142169838
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> allows them to enable it using `mkForce`

nope, `mkImageMediaOverride` is stronger than `mkForce`. only a `mkOverride N`, where N is 9 or less, will be able to overcome `mkImageMediaOverride`
