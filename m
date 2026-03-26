From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate ocaml packages to by name
Date: Thu, 26 Mar 2026 09:50:56 +0000
Message-ID: <492916.r4012716999@nixpkgs.nixlore.dev>
In-Reply-To: <492916@nixpkgs.nixlore.dev>
References: <492916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492916#pullrequestreview-4012716999
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

The one rebuild is `virt-top`, but having built it locally with and without the change to the `buildInputs`, the package works. Also running `nix store diff-closures` shows no differences and the `sha256sum` of the binary is identical in both cases.

Reviewed-by: magicquark <magicquark@users.noreply.github.com>
