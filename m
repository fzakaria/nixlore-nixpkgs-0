From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse3: {3.17.4 -> 3.18.2, modernize}
Date: Mon, 01 Jun 2026 04:39:23 +0000
Message-ID: <516786.c4589601777@nixpkgs.nixlore.dev>
In-Reply-To: <516786@nixpkgs.nixlore.dev>
References: <516786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516786#issuecomment-4589601777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that it's on staging, perhaps it's better to apply the patch unconditionally?  I see it merged upstream, and unconditional is better for earlier detection of such issues, e.g. when it no longer applies after an update.
