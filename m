From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 19:59:07 +0000
Message-ID: <452990.rc2441092881@nixpkgs.nixlore.dev>
In-Reply-To: <452990.patch.2329cce87dcc@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev> <452990.patch.2329cce87dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#discussion_r2441092881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -717,6 +717,7 @@ mapAliases ({
>    radian = throw "radian has been promoted to a top-level attribute name: `pkgs.radian`"; # added 2025-05-02
>    radicale_infcloud = radicale-infcloud; # added 2024-01-07
>    radio_beam = radio-beam; # added 2023-11-04
> +  random-user-agent = throw "python3Packages.random-user-agent has been removed as it was abandoned upstream in 2018; use fake-useragent instead"; # Added 2025-10-17

```suggestion
  random-user-agent = throw "random-user-agent has been removed as it was abandoned upstream in 2018; use fake-useragent instead"; # Added 2025-10-17
```
