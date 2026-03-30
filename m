From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Mon, 30 Mar 2026 02:33:48 +0000
Message-ID: <441878.rc3007229860@nixpkgs.nixlore.dev>
In-Reply-To: <441878.patch.cbd8fa59860e@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.patch.cbd8fa59860e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r3007229860
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/themes/material-you-theme/package.nix b/pkgs/servers/home-assistant/themes/material-you-theme/package.nix

Add
```nix
meta.changelog = "https://github.com/Nerwyn/material-you-theme/releases/tag/${src.tag}";
```
