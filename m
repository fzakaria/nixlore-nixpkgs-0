From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tp_smapi-0.45-7.2.6
Date: Tue, 22 Sep 2026 11:30:35 +0000
Message-ID: <565795.c5775651054@nixpkgs.nixlore.dev>
In-Reply-To: <565795@nixpkgs.nixlore.dev>
References: <565795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565795#issuecomment-5775651054
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream for this package is https://github.com/linux-thinkpad/tp_smapi

They have an open issue for Linux v7.2 compatibility https://github.com/linux-thinkpad/tp_smapi/issues/82

They are working on it, there's an open PR https://github.com/linux-thinkpad/tp_smapi/pull/81

I think we should mark it as incompatible with the affected kernels, and update the package once it gets merged.

- https://github.com/linux-thinkpad/tp_smapi/issues/82
- https://github.com/linux-thinkpad/tp_smapi/pull/81
