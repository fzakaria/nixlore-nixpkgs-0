From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-lts: fix check failure
Date: Thu, 23 Oct 2025 15:39:22 +0000
Message-ID: <454941.rc2455669620@nixpkgs.nixlore.dev>
In-Reply-To: <454941.r3370676645@nixpkgs.nixlore.dev>
References: <454941@nixpkgs.nixlore.dev> <454941.r3370676645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454941#discussion_r2455669620
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/0d9a8e3fa2cf9228290ed1a9a5767e6ba204edd7.patch b/pkgs/by-name/fo/forgejo/0d9a8e3fa2cf9228290ed1a9a5767e6ba204edd7.patch

Please use `fetchpatch` for this patch. No need to vendor this. It has [been merged upstream](https://codeberg.org/forgejo/forgejo/pulls/9624) and will be part of the upcoming release.

See <https://github.com/NixOS/nixpkgs/blob/8ab784840bf6010ca82262e256e407164adc48b1/pkgs/README.md#vendoring-patches>.
