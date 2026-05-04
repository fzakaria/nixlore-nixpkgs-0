From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Mon, 04 May 2026 17:55:41 +0000
Message-ID: <510698.c4373241774@nixpkgs.nixlore.dev>
In-Reply-To: <510698@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#issuecomment-4373241774
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argv0 (or maybe we can call it executable or something more descriptive?) sounds like a good idea anyway, since it usually is special and accessing it at other places inside the module is nicer without doing builtins.head config.argv
