From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Sun, 29 Nov 2026 18:34:21 +0000
Message-ID: <594593.rc4732628079@nixpkgs.nixlore.dev>
In-Reply-To: <594593.rc4731014519@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.rc4731014519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4732628079
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix

If I recall correctly, it actually can't, because that will point `meta.position` at the wrong file (see also https://github.com/NixOS/nixpkgs/pull/522416#discussion_r3292828683)
