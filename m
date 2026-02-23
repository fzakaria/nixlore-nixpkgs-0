From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: use dynamic GID instead of hardcoded 2000
Date: Mon, 23 Feb 2026 20:50:59 +0000
Message-ID: <486209.c3947267745@nixpkgs.nixlore.dev>
In-Reply-To: <486209@nixpkgs.nixlore.dev>
References: <486209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486209#issuecomment-3947267745
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From digging around I found eventually https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix and it suggests that there typically is no need to assign a gid for services.


I don't know if it is relevant but from what I know the group is created for users (e.g. parents) who need to change the timekpr configurations of other users (e.g. children).
