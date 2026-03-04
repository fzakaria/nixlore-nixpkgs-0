From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.225.13 -> 0.226.4
Date: Wed, 04 Mar 2026 18:23:45 +0000
Message-ID: <496618.rc2885366123@nixpkgs.nixlore.dev>
In-Reply-To: <496618.patch.2c9d900c6e33@nixpkgs.nixlore.dev>
References: <496618@nixpkgs.nixlore.dev> <496618.patch.2c9d900c6e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496618#discussion_r2885366123
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix

```suggestion
  buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [ "gpui_platform/runtime_shaders" ];
```

Apparently the feature flag has been moved into a different crate
