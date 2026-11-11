From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Wed, 11 Nov 2026 20:02:12 +0000
Message-ID: <519608.rc4542686415@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.f3b0b1dde682@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.f3b0b1dde682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4542686415
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkmerge-cli/package.nix b/pkgs/by-name/vp/vpkmerge-cli/package.nix

```suggestion
    mainProgram = "vpkmerge";
    maintainers = with lib.maintainers; [
      justdeeevin
      gegnep
    ];
```
