From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Wed, 11 Mar 2026 17:31:34 +0000
Message-ID: <451068.rc2919889754@nixpkgs.nixlore.dev>
In-Reply-To: <451068.patch.4fdc48ee7d9f@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev> <451068.patch.4fdc48ee7d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#discussion_r2919889754
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/winboat \
```
