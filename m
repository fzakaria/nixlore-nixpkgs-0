From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: patch vtune separately
Date: Mon, 28 Sep 2026 14:42:42 +0000
Message-ID: <567830.rc4123504337@nixpkgs.nixlore.dev>
In-Reply-To: <567830.patch.0486bb1afd6c@nixpkgs.nixlore.dev>
References: <567830@nixpkgs.nixlore.dev> <567830.patch.0486bb1afd6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567830#discussion_r4123504337
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix

Not to scope-creep, but I wonder if we can generalize this? Like have every component patch with itself and its dependencies instead of globally? Otherwise similar issues may be hiding in other components

Though we'd have to probably follow Intels dep-tree for that, which may be overcomplicated for this...
