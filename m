From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: fix missing rename
Date: Tue, 09 Dec 2025 08:49:32 +0000
Message-ID: <469232.r3556173137@nixpkgs.nixlore.dev>
In-Reply-To: <469232@nixpkgs.nixlore.dev>
References: <469232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469232#pullrequestreview-3556173137
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now my test passes:
```bash
nix eval -f pkgs/top-level/release.nix unstable.drvPath
```

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
