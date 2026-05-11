From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Mon, 11 May 2026 11:32:44 +0000
Message-ID: <453892.c4420283101@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-4420283101
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-3486308183
>
> Issue 2: Build fails with sandbox enabled

Resolved with `__darwinAllowLocalNetworking = true` (see the inline comment in `package.nix` for the why).
