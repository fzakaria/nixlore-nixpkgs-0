From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: 2.26.6 -> 2.26.8
Date: Mon, 08 Jun 2026 04:36:18 +0000
Message-ID: <513116.c4645518077@nixpkgs.nixlore.dev>
In-Reply-To: <513116@nixpkgs.nixlore.dev>
References: <513116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513116#issuecomment-4645518077
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the above was merged in 8c93d1d15d9483432d90e690b61a6174332c6107. However now [resolvelib dep of pdm is failing](https://hydra.nixos.org/build/330615863). Looks like this is due to it being overridden in pdm—probably that can be removed (or needs the patch overridden out).

Seems that [unearth dep](https://hydra.nixos.org/build/329649989) is also currently broken.
