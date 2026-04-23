From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 259.3 -> 259.5
Date: Thu, 23 Apr 2026 16:13:07 +0000
Message-ID: <499420.c4306001166@nixpkgs.nixlore.dev>
In-Reply-To: <499420@nixpkgs.nixlore.dev>
References: <499420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499420#issuecomment-4306001166
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please in the future split up commits that touch different packages. I need to backport the `libgudev` fix to https://github.com/NixOS/nixpkgs/pull/509390 but you changed it in the same commit which makes it impossible
