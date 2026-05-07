From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] nextcloud{32,33}Apps: add oidc, update all
Date: Thu, 07 May 2026 11:51:15 +0000
Message-ID: <517585.c4396845373@nixpkgs.nixlore.dev>
In-Reply-To: <517585@nixpkgs.nixlore.dev>
References: <517585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517585#issuecomment-4396845373
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cleared the mess, there is no more diff between 25.11 and master

```
[nixos@nixos:~/nixpkgs]$ git diff origin/master -- pkgs/servers/nextcloud/packages/nextcloud-apps.json

[nixos@nixos:~/nixpkgs]$ git diff origin/master -- pkgs/servers/nextcloud/packages/32.json

[nixos@nixos:~/nixpkgs]$ git diff origin/master -- pkgs/servers/nextcloud/packages/33.json

```
