From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: 0-unstable-2026-02-12 -> 0.8.2
Date: Tue, 24 Mar 2026 16:26:36 +0000
Message-ID: <502866.rc2982827428@nixpkgs.nixlore.dev>
In-Reply-To: <502866.patch.ce55533b716d@nixpkgs.nixlore.dev>
References: <502866@nixpkgs.nixlore.dev> <502866.patch.ce55533b716d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502866#discussion_r2982827428
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix

```suggestion
    extraArgs = [
      "--version-regex"
      "^v(.*)"
    ];
```

To fix automatic updates
