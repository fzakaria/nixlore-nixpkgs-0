From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] networkmanager: 1.56.0 -> 1.58.0
Date: Mon, 10 Aug 2026 09:55:11 +0000
Message-ID: <548280.r4895568124@nixpkgs.nixlore.dev>
In-Reply-To: <548280@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280#pullrequestreview-4895568124
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.

Skimmed [upstream diff](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/compare/1.56.0...1.58.0), looks okay.

- ping portion of the patch dropped thanks to https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/commit/de8d74aa08961bd7c1e7070da42dded82b64f4fc
- presumably using `clang` because we do not have `bpf-gcc` in Nixpkgs AFAICS.
- [service hardening](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/commit/cb51c4475a3bea0bff6f7ab0a32b09a8b098d419) but I do not expect any of these to affect plug-ins.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
