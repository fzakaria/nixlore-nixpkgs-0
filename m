From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snpeff: symlink to camelCase
Date: Tue, 15 Jul 2025 23:03:43 +0000
Message-ID: <425595.r3022568250@nixpkgs.nixlore.dev>
In-Reply-To: <425595@nixpkgs.nixlore.dev>
References: <425595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425595#pullrequestreview-3022568250
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In general I'm not positive on this PR, as it stands it breaks things for current users by renaming the wrappers, introduces a dependency on python, and adds a substantial script (nixpkgs is already quite large).

There is already a way to adjust JVM runtime options via the environment variable `JAVA_TOOL_OPTIONS`, it sounds most of this PR could be a patch to nf-core instead to make the pipelines less conda specific.
