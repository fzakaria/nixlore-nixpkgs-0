From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matcha: fix build by using buildGoLatestModule
Date: Wed, 03 Jun 2026 13:11:25 +0000
Message-ID: <527552.rc3348723986@nixpkgs.nixlore.dev>
In-Reply-To: <527552.patch.e3861183e96e@nixpkgs.nixlore.dev>
References: <527552@nixpkgs.nixlore.dev> <527552.patch.e3861183e96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527552#discussion_r3348723986
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix

going to have to update this one too
```suggestion
  buildLatestGoModule,
```
