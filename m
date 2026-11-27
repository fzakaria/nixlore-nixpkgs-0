From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blizznux: init at 0.2.46
Date: Fri, 27 Nov 2026 09:25:27 +0000
Message-ID: <585181.c7214663676@nixpkgs.nixlore.dev>
In-Reply-To: <585181@nixpkgs.nixlore.dev>
References: <585181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585181#issuecomment-7214663676
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to v0.2.46, rebased onto current `master`, dropped the inline `postPatch` workarounds in favor of `BLIZZNUX_UMU` from BlizzNux/launcher#62, and validated with `nixpkgs-vet`. Triggering a fresh `nixpkgs-review-gha` build now.
