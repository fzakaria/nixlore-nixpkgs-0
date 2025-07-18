From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] matrix-authentication-service: 0.17.1 -> 0.19.0
Date: Fri, 18 Jul 2025 08:18:11 +0000
Message-ID: <426203.c3088335983@nixpkgs.nixlore.dev>
In-Reply-To: <426203@nixpkgs.nixlore.dev>
References: <426203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426203#issuecomment-3088335983
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running phase: installCheckPhase
> Executing versionCheckPhase
> versionCheckHook: /nix/store/c5jmc9v7dc2chcx7jy2k4z2wgf5qlw06-matrix-authentication-service-0.19.0/bin/matrix-authentication-service was not found, or is not an executable

@teutat3s @Videl The `versionnCheckHook` is apparently doing something different on 25.05. Should we maybe only backport the version bump without the commit that adds the hook?
