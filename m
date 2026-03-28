From: "dignifiedalpaca" <dignifiedalpaca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recordbox: fix build
Date: Sat, 28 Mar 2026 21:41:53 +0000
Message-ID: <503213.c4148865337@nixpkgs.nixlore.dev>
In-Reply-To: <503213@nixpkgs.nixlore.dev>
References: <503213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503213#issuecomment-4148865337
X-GitHub-Login: dignifiedalpaca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this is due to upstream still using glycin 2 (Rust)? If upstream used glycin 3, we could just use the hooks provided by libglycin.

They do on main -- apparently they're very close ([writing release notes](https://codeberg.org/edestcroix/Recordbox/issues/208#issuecomment-12176712)) to the next release
