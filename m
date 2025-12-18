From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Thu, 18 Dec 2025 19:51:23 +0000
Message-ID: <471684.c3671982849@nixpkgs.nixlore.dev>
In-Reply-To: <471684@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3671982849
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, the second issue was caused because the package read the HOME env var at comple time instead of runtime.
I've created a [pull request](https://github.com/neon-mmd/websurfx/pull/718) upstream to fix this issue.
If it gets merged and lands in a new release, this pull request should be ready for review.

Have a great day!
