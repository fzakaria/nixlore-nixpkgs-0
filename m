From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Sat, 30 Aug 2025 14:43:20 +0000
Message-ID: <438558.c3239312561@nixpkgs.nixlore.dev>
In-Reply-To: <438558@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#issuecomment-3239312561
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really understand the freeform system

This doesn't really have anything to do with being a free form type. The type is "attrsOf (etc.)", i.e. an attrset where the values are int/str/etc.

The submodule/freeformType aspect just means you don't need to list out the _inner_ options exhaustively, but you want to specify _some_ of them via `mkOption` as hints/typechecks for the end user.
