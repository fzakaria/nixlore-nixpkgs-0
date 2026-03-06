From: "Aras14HD" <Aras14HD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: 1.3.7 -> 1.3.8
Date: Fri, 06 Mar 2026 15:33:34 +0000
Message-ID: <491622.rc2896425194@nixpkgs.nixlore.dev>
In-Reply-To: <491622.patch.787689860ba7@nixpkgs.nixlore.dev>
References: <491622@nixpkgs.nixlore.dev> <491622.patch.787689860ba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491622#discussion_r2896425194
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/classicube/package.nix b/pkgs/by-name/cl/classicube/package.nix

You forgot the closing paren moving to finalAttrs.
```suggestion
  });
```
