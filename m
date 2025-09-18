From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freelens: v1.5.3
Date: Thu, 18 Sep 2025 16:18:20 +0000
Message-ID: <444011.rc2360136166@nixpkgs.nixlore.dev>
In-Reply-To: <444011.patch.649c63384216@nixpkgs.nixlore.dev>
References: <444011@nixpkgs.nixlore.dev> <444011.patch.649c63384216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444011#discussion_r2360136166
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18170,12 +18164,6 @@
> [...]
>      keys = [ { fingerprint = "F729 2594 6F58 0B05 8FB3  F271 9C55 E636 426B 40A9"; } ];
>    };
> -  netbrain = {
> -    email = "kim@heldig.org";
> -    github = "netbrain";
> -    githubId = 341643;
> -    name = "Kim Eik";
> -  };

and now you messed up and removed some entries. ONLY YOURS should be touched. Don't worry tho, this is just a matter of `git checkout master maintainers` and re-adding your entry manually
