From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud35: init at 35.0.0
Date: Sat, 19 Sep 2026 13:54:10 +0000
Message-ID: <564265.rc4053368450@nixpkgs.nixlore.dev>
In-Reply-To: <564265.patch.5efade623f76@nixpkgs.nixlore.dev>
References: <564265@nixpkgs.nixlore.dev> <564265.patch.5efade623f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564265#discussion_r4053368450
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix

```suggestion
      default = [ "php84" "php85" ];
```

php 8.5 seems officially supported https://github.com/nextcloud/server/blob/da02f41d1cc73607084cd675ee1d849fc8cd2de1/.github/workflows/files-external.yml#L19
