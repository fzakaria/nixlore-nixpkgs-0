From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix unknown type name `__u128` on aarch64
Date: Fri, 27 Nov 2026 01:37:16 +0000
Message-ID: <580678.c7207439361@nixpkgs.nixlore.dev>
In-Reply-To: <580678@nixpkgs.nixlore.dev>
References: <580678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580678#issuecomment-7207439361
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like unconditionalizing this patch fell through the cracks: https://github.com/NixOS/nixpkgs/pull/581705. If anyone could take a look, I'd appreciate that! :)
