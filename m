From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: don't apply autoPatchelfHook on darwin
Date: Fri, 05 Dec 2025 10:01:08 +0000
Message-ID: <464391.c3616130195@nixpkgs.nixlore.dev>
In-Reply-To: <464391@nixpkgs.nixlore.dev>
References: <464391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464391#issuecomment-3616130195
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks OK at a glance.  On aarch64-darwin it still evals as broken (some dependency perhaps), but it builds if forced.   EDIT: I forgot to explicitly write that on x86_64-darwin it evals OK.
