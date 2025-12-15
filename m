From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vex-tui: init at 2.0.1
Date: Mon, 15 Dec 2025 22:06:51 +0000
Message-ID: <471120.rc2621020468@nixpkgs.nixlore.dev>
In-Reply-To: <471120.patch.44751112653e@nixpkgs.nixlore.dev>
References: <471120@nixpkgs.nixlore.dev> <471120.patch.44751112653e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471120#discussion_r2621020468
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vex-tui/package.nix b/pkgs/by-name/ve/vex-tui/package.nix

```suggestion

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${finalAttrs.version}"
  ];
```

see https://github.com/CodeOne45/vex-tui/blob/654957a3e99f4281e822f28714c32a3ed7e8fd60/Makefile#L17C28-L17C54
