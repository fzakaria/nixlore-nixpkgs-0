From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliprelay: init at 0.7.2
Date: Tue, 30 Jun 2026 15:42:50 +0000
Message-ID: <508723.rc3500027755@nixpkgs.nixlore.dev>
In-Reply-To: <508723.patch.5ebd18cb2953@nixpkgs.nixlore.dev>
References: <508723@nixpkgs.nixlore.dev> <508723.patch.5ebd18cb2953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508723#discussion_r3500027755
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliprelay/package.nix b/pkgs/by-name/cl/cliprelay/package.nix

After trying this with a different package, --use-github-releases should also be added here. Sorry! :)

```suggestion
    extraArgs = [
      "--use-github-releases"
      "--version-regex=mac/v(.+)"
    ];
```
