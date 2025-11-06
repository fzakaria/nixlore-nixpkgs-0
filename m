From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] spandsp: backport additional memory safety fix
Date: Thu, 06 Nov 2025 13:46:31 +0000
Message-ID: <459116.c3497342189@nixpkgs.nixlore.dev>
In-Reply-To: <459116@nixpkgs.nixlore.dev>
References: <459116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459116#issuecomment-3497342189
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, are the rebuilds so big that we need to be hacky about it? At least darwin rebuilds look small enough to include it rightaway (unless I'm missing something, like NixOS Tests?)
