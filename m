From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mantohtml: init at 2.0.1
Date: Mon, 15 Dec 2025 08:30:48 +0000
Message-ID: <470953.rc2618458003@nixpkgs.nixlore.dev>
In-Reply-To: <470953.patch.3736f560eb90@nixpkgs.nixlore.dev>
References: <470953@nixpkgs.nixlore.dev> <470953.patch.3736f560eb90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470953#discussion_r2618458003
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mantohtml/package.nix b/pkgs/by-name/ma/mantohtml/package.nix

```suggestion
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
    maintainers = [ lib.maintainers.matthiasbeyer ];
```
