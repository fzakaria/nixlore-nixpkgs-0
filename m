From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Wed, 23 Jul 2025 13:49:54 +0000
Message-ID: <426290.c3108683896@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#issuecomment-3108683896
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW building individual in-tree modules as separate outputs or separate packages would probably help there, but is a non-trivial task.

I guess that would add much more complexity compared to what's proposed here. Note that depmod configs can already be used, but in a rather hacky way. depmod is meant to handle such cases though. I think it's good to allow users doing their own configurations. So we can just leave the kernel package as is and treat it as kind of a default. If there are any conflicts among kernel modules people can just configure overrides.
