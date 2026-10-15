From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "patchelf: 0.15.2 -> 0.19.2"
Date: Thu, 15 Oct 2026 03:48:57 +0000
Message-ID: <574157.c6183956196@nixpkgs.nixlore.dev>
In-Reply-To: <574157@nixpkgs.nixlore.dev>
References: <574157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574157#issuecomment-6183956196
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either way, touching (the default) patchelf rebuilds linux stdenvs.  I really want to avoid that in the current `staging-next` iteration.
