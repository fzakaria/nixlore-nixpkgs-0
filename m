From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libpfm: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:29:42 +0000
Message-ID: <552001.rc3786971020@nixpkgs.nixlore.dev>
In-Reply-To: <552001.patch.219eb5101523@nixpkgs.nixlore.dev>
References: <552001@nixpkgs.nixlore.dev> <552001.patch.219eb5101523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552001#discussion_r3786971020
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpfm/package.nix b/pkgs/by-name/li/libpfm/package.nix

```suggestion
      --replace-fail '($(SYS),WINDOWS)' '($(SYS),Windows)'
```
