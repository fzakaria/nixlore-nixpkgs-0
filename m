From: "machitgarha" <machitgarha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for `pkgsCross.mingwW64.gtkmm4`
Date: Sun, 04 Jan 2026 20:02:19 +0000
Message-ID: <476888.c3708382280@nixpkgs.nixlore.dev>
In-Reply-To: <476888@nixpkgs.nixlore.dev>
References: <476888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476888#issuecomment-3708382280
X-GitHub-Login: machitgarha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some questions I have:

1. Should I do it in one big WIP PR, or open separate PRs for each package?
2. What are the best practices? I've seen using `lib.meta.availableOn` in #287077, but I'm not sure whether this should be used, or plain `hostPlatform.isMinGW`.
