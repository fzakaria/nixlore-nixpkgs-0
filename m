From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Mon, 16 Mar 2026 17:44:32 +0000
Message-ID: <495932.rc2941949144@nixpkgs.nixlore.dev>
In-Reply-To: <495932.rc2937837245@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev> <495932.rc2937837245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#discussion_r2941949144
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix

Hrm. Overlay should already be disabled on Darwin.

```
        (lib.cmakeBool "overlay" (!stdenv.hostPlatform.isDarwin))
```
