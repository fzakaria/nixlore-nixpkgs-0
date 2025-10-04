From: "Ovyerus" <Ovyerus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.9.0 -> 25.11.0
Date: Sat, 04 Oct 2025 12:15:59 +0000
Message-ID: <448102.rc2403942646@nixpkgs.nixlore.dev>
In-Reply-To: <448102.rc2400715860@nixpkgs.nixlore.dev>
References: <448102@nixpkgs.nixlore.dev> <448102.rc2400715860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448102#discussion_r2403942646
X-GitHub-Login: Ovyerus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix

Looks like `mode` is only ever `test` or `development`:

https://github.com/actualbudget/actual/blob/7846d2e78753ebdd3d0097748a1429818e5e8d96/packages/sync-server/src/app.ts#L71-L73

https://github.com/actualbudget/actual/blob/7846d2e78753ebdd3d0097748a1429818e5e8d96/packages/sync-server/src/load-config.js#L74
