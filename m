From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: don't apply autoPatchelfHook on darwin
Date: Wed, 03 Dec 2025 09:29:38 +0000
Message-ID: <464391.c3605894702@nixpkgs.nixlore.dev>
In-Reply-To: <464391@nixpkgs.nixlore.dev>
References: <464391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464391#issuecomment-3605894702
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with this PR, `sherpa` remains marked as broken and it won't build even when override it, erroring out on the `patchelf` command pointed out above (on aarch64-darwin).
