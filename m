From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.ulex: use pname and version
Date: Mon, 20 Oct 2025 19:37:04 +0000
Message-ID: <451451.c3423467485@nixpkgs.nixlore.dev>
In-Reply-To: <451451@nixpkgs.nixlore.dev>
References: <451451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451451#issuecomment-3423467485
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's normal: OCaml only does `recurseIntoAttrs` for 5.3, and `ulex` only supports OCaml 4.xx.
