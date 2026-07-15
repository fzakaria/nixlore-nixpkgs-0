From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: Refactor with an eye for performance
Date: Wed, 15 Jul 2026 14:29:26 +0000
Message-ID: <525094.c4981734606@nixpkgs.nixlore.dev>
In-Reply-To: <525094@nixpkgs.nixlore.dev>
References: <525094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525094#issuecomment-4981734606
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reason is that nixpkgs is full of cargo culting and we don't want to have known bad patterns around, regardless of exactly how much it affects performance numbers.
