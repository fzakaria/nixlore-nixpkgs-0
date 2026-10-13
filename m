From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libcec: fix pythonSupport
Date: Tue, 13 Oct 2026 11:11:40 +0000
Message-ID: <573303.c6144253661@nixpkgs.nixlore.dev>
In-Reply-To: <573303@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303#issuecomment-6144253661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libcec is a "library" package so we should install libraries to `$out` and binaries to `$bin` (instead of installing binaries to `$out` and libraries to `$lib`)

well yes and no. python is notoriously bad in working with multiple outputs, a standard compiled package works pretty well with that setup.
