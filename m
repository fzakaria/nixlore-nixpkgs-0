From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clavy: init at 0.1.1
Date: Mon, 11 May 2026 14:33:51 +0000
Message-ID: <508647.rc3219731252@nixpkgs.nixlore.dev>
In-Reply-To: <508647.patch.9d90a264ae0a@nixpkgs.nixlore.dev>
References: <508647@nixpkgs.nixlore.dev> <508647.patch.9d90a264ae0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508647#discussion_r3219731252
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clavy/package.nix b/pkgs/by-name/cl/clavy/package.nix

```suggestion
    changelog = "https://github.com/rami3l/clavy/releases/tag/${finalAttrs.src.tag}";
```
Small nitpick, but better imo
Since the changelog is directly linked to Github's tag
