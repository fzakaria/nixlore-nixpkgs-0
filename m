From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: init at 0.1.10
Date: Thu, 23 Jul 2026 08:45:22 +0000
Message-ID: <514273.rc3636729181@nixpkgs.nixlore.dev>
In-Reply-To: <514273.patch.7af511f42fb7@nixpkgs.nixlore.dev>
References: <514273@nixpkgs.nixlore.dev> <514273.patch.7af511f42fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514273#discussion_r3636729181
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obscura/update.sh b/pkgs/by-name/ob/obscura/update.sh

```suggestion
VERSION=$(nix-instantiate --raw --eval -E "with import ./. {}; obscura.version")
```
Otherwise it will pick up the system nixpkgs
