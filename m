From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Thu, 07 May 2026 12:38:46 +0000
Message-ID: <453892.c4397162422@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-4397162422
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package currently fails at runtime with a missing consola dependency:
```
Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'consola' imported from
/nix/store/…-ccusage-18.0.11/lib/ccusage/dist/logger-ldmLz8fy.js
```
