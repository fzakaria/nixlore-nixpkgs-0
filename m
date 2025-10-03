From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2: 2.14.6 -> 2.15.0
Date: Fri, 03 Oct 2025 20:15:18 +0000
Message-ID: <444599.rc2403247174@nixpkgs.nixlore.dev>
In-Reply-To: <444599.rc2403239265@nixpkgs.nixlore.dev>
References: <444599@nixpkgs.nixlore.dev> <444599.rc2403239265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444599#discussion_r2403247174
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix

Ah, I might have misunderstood. It looks like `pythonSupport` in libxml2 itself exposes functionality directly through the CPython C-API, while lxml provides independent bindings to the C-API of libxml2 through Cython.
