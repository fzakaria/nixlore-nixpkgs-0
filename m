From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 20 Nov 2026 13:27:51 +0000
Message-ID: <583190.rc4642985678@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.bb77654cdb91@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.bb77654cdb91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4642985678
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yoga/package.nix b/pkgs/by-name/yo/yoga/package.nix

```suggestion
  meta = {
    description = "Yoga is an embeddable layout engine targeting web standards.";
    homepage = "https://github.com/react/yoga";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ arntanguy ];
    platforms = lib.platforms.unix ++ lib.platforms.windows;
  };
```
