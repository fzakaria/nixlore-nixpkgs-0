From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Sun, 10 May 2026 09:00:26 +0000
Message-ID: <453892.c4414895829@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-4414895829
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I and several others confirmed

> https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-3486308183
>
> Issue 1: Platform-specific hash mismatch

on different platforms. It is solved by stopping pnpm from auto-downloading per-platform node/bun binaries.
