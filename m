From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch with --target-host stuck at copying files
Date: Fri, 07 Nov 2025 09:18:21 +0000
Message-ID: <459273.c3501442916@nixpkgs.nixlore.dev>
In-Reply-To: <459273@nixpkgs.nixlore.dev>
References: <459273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459273#issuecomment-3501442916
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have `ControlPersist=60` set, so I'm pretty sure you're hitting #456221
