From: "dudeofawesome" <dudeofawesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fork: init at 2.57.1
Date: Wed, 08 Oct 2025 09:31:23 +0000
Message-ID: <449687.rc2413217922@nixpkgs.nixlore.dev>
In-Reply-To: <449687.patch.f4cbd1fbc9f6@nixpkgs.nixlore.dev>
References: <449687@nixpkgs.nixlore.dev> <449687.patch.f4cbd1fbc9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449687#discussion_r2413217922
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7020,6 +7020,12 @@
>      name = "Will Dietz";
>      keys = [ { fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8"; } ];
>    };
> +  dudeofawesome = {
> +    email = "tourist-04.iced@icloud.com";
> +    github = "dudeofawesome";
> +    githubId = 1683595;
> +    name = "Louis Orleans";

I'm already signing my commits, so I'd like to add my fingerprint here, but I'm struggling to understand [the docs for this](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#individual-maintainer-list). 

I _think_ my fingerprint is:

```nix
keys = [ { fingerprint = "125C 8A6F 6C77 4C91 B1FF  CB24 89E7 F96D 1ED0 50F3"; } ];
```

but I'm not certain how to verify that.
