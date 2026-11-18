From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libksba: enable strictDeps, structuredAttrs, add pkgConfigModules and testMetaPkgConfig
Date: Wed, 18 Nov 2026 20:36:53 +0000
Message-ID: <589935.r5964639164@nixpkgs.nixlore.dev>
In-Reply-To: <589935@nixpkgs.nixlore.dev>
References: <589935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589935#pullrequestreview-5964639164
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] diff looks good
- [x] builds
- [ ] CA hash matches

The CA hashes did not match. It embeds build time info, block device info, and store path info.

https://github.com/user-attachments/assets/5cf014f5-ebe4-4a72-8945-973fdee8ede1

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
