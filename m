From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliprelay: init at 0.7.2
Date: Mon, 29 Jun 2026 10:28:04 +0000
Message-ID: <508723.rc3490994061@nixpkgs.nixlore.dev>
In-Reply-To: <508723.patch.5ebd18cb2953@nixpkgs.nixlore.dev>
References: <508723@nixpkgs.nixlore.dev> <508723.patch.5ebd18cb2953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508723#discussion_r3490994061
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliprelay/package.nix b/pkgs/by-name/cl/cliprelay/package.nix

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex=mac/v(.+)"
    ];
  };
```
