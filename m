From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailcap: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:31:57 +0000
Message-ID: <551993.rc3786984950@nixpkgs.nixlore.dev>
In-Reply-To: <551993.patch.b0e4460ffe72@nixpkgs.nixlore.dev>
References: <551993@nixpkgs.nixlore.dev> <551993.patch.b0e4460ffe72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551993#discussion_r3786984950
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix

```suggestion
    substituteInPlace mailcap --replace-fail "/usr/bin/" ""
```
