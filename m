From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshadinglanguage: remove libclang as shared lib
Date: Tue, 28 Jul 2026 03:03:01 +0000
Message-ID: <546530.rc3662440116@nixpkgs.nixlore.dev>
In-Reply-To: <546530.patch.fc6c01f1e4d2@nixpkgs.nixlore.dev>
References: <546530@nixpkgs.nixlore.dev> <546530.patch.fc6c01f1e4d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546530#discussion_r3662440116
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch b/pkgs/by-name/op/openshadinglanguage/libclang-no-shared.patch

I would like to better understand why upstream does this, and why we don’t need it even in “shared” mode (admittedly I don’t get it), to see if this or something similar can be upstreamed. Needs investigation though and that may take some time.
