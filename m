From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-25.11] lixPackageSets.git: 2.95.0-pre-20251121_b707403a3080 -> 2.95.0-pre-20251219_c1debca36b9e
Date: Sat, 10 Jan 2026 10:18:11 +0000
Message-ID: <477270.c3732335977@nixpkgs.nixlore.dev>
In-Reply-To: <477270@nixpkgs.nixlore.dev>
References: <477270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477270#issuecomment-3732335977
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds (including the usual tests) after rebasing to `release-25.11` on x86_64-linux.

To any committer who may want to merge this: please change the target to `release-25.11` if possible, the only reason this targeted staging was that it depends on https://github.com/NixOS/nixpkgs/pull/472912 which has arrived by now.
