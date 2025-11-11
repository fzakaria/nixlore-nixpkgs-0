From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitsi-meet: 1.0.8043 -> 1.0.8792, from GitHub
Date: Tue, 11 Nov 2025 06:31:08 +0000
Message-ID: <426541.c3515192757@nixpkgs.nixlore.dev>
In-Reply-To: <426541@nixpkgs.nixlore.dev>
References: <426541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426541#issuecomment-3515192757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want, we could ignore the vulns by removing `inherit (olm.meta) knownVulnerabilities;` in `pkgs/by-name/ji/jitsi-meet/package.nix`, but to me that is just as incorrect...

Rather, we should make element-web override jitsi-meet to remove its knownVulnerabilities since afaik element-web doesn't use the vulnerable code.
