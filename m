From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: enable __structuredAttrs and strictDeps
Date: Sun, 23 Aug 2026 22:35:46 +0000
Message-ID: <555851.rc3839780165@nixpkgs.nixlore.dev>
In-Reply-To: <555851.patch.da384d29c976@nixpkgs.nixlore.dev>
References: <555851@nixpkgs.nixlore.dev> <555851.patch.da384d29c976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555851#discussion_r3839780165
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix

```suggestion
  ]
  ++ optionals vulkanSupport [
    shaderc
  ];
```
