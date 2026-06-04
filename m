From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awesome-slugify: drop
Date: Thu, 04 Jun 2026 00:03:57 +0000
Message-ID: <527630.rc3352631088@nixpkgs.nixlore.dev>
In-Reply-To: <527630.patch.a40b1f6d99d7@nixpkgs.nixlore.dev>
References: <527630@nixpkgs.nixlore.dev> <527630.patch.a40b1f6d99d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527630#discussion_r3352631088
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awesome-slugify/default.nix b/pkgs/development/python-modules/awesome-slugify/default.nix

```suggestion
        --replace-fail 'Unidecode>=0.04.14,<0.05' 'Unidecode>=0.04.14'
```
