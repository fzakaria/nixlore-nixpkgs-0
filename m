From: "dabao1955" <dabao1955@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sun, 17 Aug 2025 05:06:34 +0000
Message-ID: <433118.c3194134083@nixpkgs.nixlore.dev>
In-Reply-To: <433118@nixpkgs.nixlore.dev>
References: <433118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433118#issuecomment-3194134083
X-GitHub-Login: dabao1955
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch is more than necessary. Simply remove `DESTINATION /usr/bin/` and `DESTINATION /usr/lib/` should be enough.

It causes
ninja: error: unknown target 'install'
