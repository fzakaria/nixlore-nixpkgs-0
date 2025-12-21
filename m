From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: enable fetchTags
Date: Sun, 21 Dec 2025 16:30:43 +0000
Message-ID: <473003.rc2637944051@nixpkgs.nixlore.dev>
In-Reply-To: <473003.patch.27d2e0e7fd63@nixpkgs.nixlore.dev>
References: <473003@nixpkgs.nixlore.dev> <473003.patch.27d2e0e7fd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473003#discussion_r2637944051
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix

But this is relying on tags... Maybe you should use `leaveDotGit = true;` and delete `.git` manually?
