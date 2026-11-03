From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: enable structuredAttrs for backend
Date: Tue, 03 Nov 2026 01:34:59 +0000
Message-ID: <581745.c6593087398@nixpkgs.nixlore.dev>
In-Reply-To: <581745@nixpkgs.nixlore.dev>
References: <581745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581745#issuecomment-6593087398
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating this! It looks like it will conflict with https://github.com/NixOS/nixpkgs/pull/581188 so I ended up cherry-picking this in that branch, and enabling structuredAttrs on all the other sub-derivations as well
