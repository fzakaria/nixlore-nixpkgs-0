From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Thu, 29 Oct 2026 23:55:27 +0000
Message-ID: <578539.rc4419114484@nixpkgs.nixlore.dev>
In-Reply-To: <578539.rc4419016071@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev> <578539.rc4419016071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539#discussion_r4419114484
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch b/pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch

Not a maintainer, but keeping the header looks fine to me. It records the commit from the upstream PR (intel/llvm#23628) the change comes from, which helps to check it against upstream once that PR is merged.
