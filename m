From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: pnpm_10_29_2 -> pnpm_10
Date: Sat, 27 Jun 2026 08:30:11 +0000
Message-ID: <535716.c4816092318@nixpkgs.nixlore.dev>
In-Reply-To: <535716@nixpkgs.nixlore.dev>
References: <535716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535716#issuecomment-4816092318
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was able to build and rebuild pnpmDeps

The hash has a pretty low chance of changing, as these were once built with pnpm 10.30.0 (https://github.com/NixOS/nixpkgs/pull/488068) and it was reverted in https://github.com/NixOS/nixpkgs/pull/492206 because it broken signal-desktop, splayer, and potentially more packages. They crash at runtime, you can check the bad error logs in https://github.com/NixOS/nixpkgs/issues/492121.
