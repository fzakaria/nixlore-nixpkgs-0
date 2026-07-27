From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 13:01:12 +0000
Message-ID: <502310.c5091614483@nixpkgs.nixlore.dev>
In-Reply-To: <502310@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#issuecomment-5091614483
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcap_ng would be nice to avoid C, but agree that the extra complexity of the integration layer is probably not worth it, especially since this C program is quite simple anyway.

I do notice that the regular wrapper C src and drv is vendored next to the NixOS module…curious if you think that would be better than exposing in pkgs?
