From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 28 Aug 2026 12:35:33 +0000
Message-ID: <550073.rc3880604420@nixpkgs.nixlore.dev>
In-Reply-To: <550073.rc3831008129@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.rc3831008129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3880604420
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/config b/pkgs/by-name/bo/bonfire/config

Unfortunately required to satisfy Nixpkgs' CI which is not aware that it's not used even though it's referenced in generated `deps.nix`
