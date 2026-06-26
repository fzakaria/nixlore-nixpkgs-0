From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Fri, 26 Jun 2026 18:16:54 +0000
Message-ID: <450469.rc3483317776@nixpkgs.nixlore.dev>
In-Reply-To: <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r3483317776
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix

```suggestion
  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
```
