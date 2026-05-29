From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Fri, 29 May 2026 10:35:07 +0000
Message-ID: <512018.r4388764308@nixpkgs.nixlore.dev>
In-Reply-To: <512018@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#pullrequestreview-4388764308
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code-wise, LGTM.

I tested with `--sudo` and `-S` both in local and remote activations. Seems to works fine.

I did not test the new run0 based system, but since others already said it works fine, I will trust it.

@r-vdp feel free to merge this. I am out next week, so I prefer to not merge myself.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
