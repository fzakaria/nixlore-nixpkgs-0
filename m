From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Fri, 07 Nov 2025 11:23:45 +0000
Message-ID: <458867.c3501985573@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3501985573
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said for the upcoming release this PR feels like a good middle ground.

The effect of the change looks good, I tested it with some packages. I'm worried the patch on the toolchain will introduce other issues. But given the situation with the release, we should go ahead and merge it (will there be another staging-next cycle before the release? Otherwise we should coordinate with the staging team how to get this into the current cycle).
