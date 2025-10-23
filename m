From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.2.13 -> 2.2.14
Date: Thu, 23 Oct 2025 19:10:47 +0000
Message-ID: <454793.rc2456848765@nixpkgs.nixlore.dev>
In-Reply-To: <454793.patch.132f71fa5def@nixpkgs.nixlore.dev>
References: <454793@nixpkgs.nixlore.dev> <454793.patch.132f71fa5def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454793#discussion_r2456848765
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix

```suggestion
         Whether a PostgreSQL database should be automatically created and
         configured on the local host.
```

A release note entry in the breaking change section for the few users that use `nixos/miniflux` with an external database might be a good idea too.
