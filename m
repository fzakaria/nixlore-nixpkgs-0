From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonscraper: init at 1.5.13
Date: Thu, 27 Aug 2026 21:29:05 +0000
Message-ID: <556971.rc3876018139@nixpkgs.nixlore.dev>
In-Reply-To: <556971.patch.5716d3963056@nixpkgs.nixlore.dev>
References: <556971@nixpkgs.nixlore.dev> <556971.patch.5716d3963056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556971#discussion_r3876018139
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonscraper/package.nix b/pkgs/by-name/mo/moonscraper/package.nix

Are there some more `.so`s in `Plugins/` that we're not copying, or is this same as
 
```suggestion
    install -Dm644 -t "$out/lib/moonscrapper" "Moonscraper Chart Editor_Data/Plugins/x86_64"/*.so
```
