From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yo: 5.1.0 -> 7.0.0; adopted
Date: Tue, 14 Apr 2026 17:00:12 +0000
Message-ID: <488571.rc3081135733@nixpkgs.nixlore.dev>
In-Reply-To: <488571.patch.3ffa4a0ec1a2@nixpkgs.nixlore.dev>
References: <488571@nixpkgs.nixlore.dev> <488571.patch.3ffa4a0ec1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488571#discussion_r3081135733
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yo/package.nix b/pkgs/by-name/yo/yo/package.nix
> @@ -1,35 +1,21 @@
> [...]
> -      repo = "yo";
> -      rev = "96ebb14020a7f3f10699b3f88eadfa063a9e6b07";
> -      hash = "sha256-wMxH9Er+gb6rsSEgmH0zA4d6yvP2PSpsV+A0nBTIxBI=";
> -    };
> -    hash = "sha256-7TAH4Im+H7fbjI0xUxYZficcFQNZbweK2U0hGCZV+lQ=";
> -  };
> -
> -  postPatch = "cp -v ${npmDeps.src}/package-lock.json ./package-lock.json";

O.o

this was a solution i've never seen before, honestly kinda impressed by the creativity
