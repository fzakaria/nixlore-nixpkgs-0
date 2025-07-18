From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users-groups: users added to extraGroups even when enabled = false
Date: Fri, 18 Jul 2025 21:11:32 +0000
Message-ID: <426469.c3090728573@nixpkgs.nixlore.dev>
In-Reply-To: <426469@nixpkgs.nixlore.dev>
References: <426469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426469#issuecomment-3090728573
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to just be adding users to the group regardless of enabled status

https://github.com/NixOS/nixpkgs/blob/6012a1e5ba20eaf528a28b37448fbbca5c1e5861/nixos/modules/config/users-groups.nix#L537-L539
