From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Tue, 30 Dec 2025 14:37:42 +0000
Message-ID: <472800.rc2653143776@nixpkgs.nixlore.dev>
In-Reply-To: <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev> <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#discussion_r2653143776
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix

```suggestion
    "-DYOSYS_CONFIG=${yosys}/bin/yosys-config"
```
