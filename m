From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sofka: init at 0.43.0
Date: Wed, 09 Dec 2026 13:46:27 +0000
Message-ID: <588717.rc4857433936@nixpkgs.nixlore.dev>
In-Reply-To: <588717.patch.6296fa7a9638@nixpkgs.nixlore.dev>
References: <588717@nixpkgs.nixlore.dev> <588717.patch.6296fa7a9638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588717#discussion_r4857433936
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sofka/package.nix b/pkgs/by-name/so/sofka/package.nix

```suggestion
    maintainers = with lib.maintainers; [ 
      kevinastone
      jakuzure
    ];
```
