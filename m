From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_25-ea: init at 25-ea-32
Date: Tue, 12 Aug 2025 17:16:02 +0000
Message-ID: <430508.c3180274616@nixpkgs.nixlore.dev>
In-Reply-To: <430508@nixpkgs.nixlore.dev>
References: <430508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430508#issuecomment-3180274616
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has been integrated into the https://github.com/nixpkgs-jdk-ea `jdk-ea-25` branch. This allows you to run/test it with:

```
NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:nixpkgs-jdk-ea/nixpkgs/jdk-ea-25#graalvmPackages.graalvm-oracle_25-ea
```
