From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Mon, 10 Aug 2026 22:57:38 +0000
Message-ID: <425585.rc3754041890@nixpkgs.nixlore.dev>
In-Reply-To: <425585.patch.33b4f6098aec@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.patch.33b4f6098aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r3754041890
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plwm/package.nix b/pkgs/by-name/pl/plwm/package.nix

macos build is broken
https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/31439852628/job/93622110996

not sure if can be fixed or if it is unsupported. whatever is the case please update `meta.platforms` or include darwin in `badPlatforms`
