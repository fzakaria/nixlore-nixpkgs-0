From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: fix rdpclient linking with Go 1.26.11
Date: Mon, 16 Nov 2026 20:00:38 +0000
Message-ID: <588350.rc4590818290@nixpkgs.nixlore.dev>
In-Reply-To: <588350.patch.05ec415d9451@nixpkgs.nixlore.dev>
References: <588350@nixpkgs.nixlore.dev> <588350.patch.05ec415d9451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588350#discussion_r4590818290
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/teleport/default.nix b/pkgs/build-support/teleport/default.nix

```suggestion
      (replaceVars ./rdpclient.patch {
        inherit rdpClient;
      })
```
