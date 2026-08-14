From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libstemmer: enable strictDeps, enable structuredAttrs, modernize
Date: Fri, 14 Aug 2026 20:16:00 +0000
Message-ID: <552689.rc3786890495@nixpkgs.nixlore.dev>
In-Reply-To: <552689.patch.50d9364ebe5b@nixpkgs.nixlore.dev>
References: <552689@nixpkgs.nixlore.dev> <552689.patch.50d9364ebe5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552689#discussion_r3786890495
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstemmer/package.nix b/pkgs/by-name/li/libstemmer/package.nix

```suggestion
      --replace './snowball' '${lib.getExe' buildPackages.libstemmer "snowball"}'
```
