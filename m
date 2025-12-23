From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] fix pkgsMusl.stdenv
Date: Tue, 23 Dec 2025 07:21:16 +0000
Message-ID: <473403.c3685485172@nixpkgs.nixlore.dev>
In-Reply-To: <473403@nixpkgs.nixlore.dev>
References: <473403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473403#issuecomment-3685485172
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds OK to me to have it in nixpkgs, at a glance, with infra as codeowner for that file.  It could be cross-linked from some places, e.g. from `maintainers/scripts/bootstrap-files/refresh-tarballs.bash`

EDIT: ah, I didn't realize that the generated commits have lots of info already.
