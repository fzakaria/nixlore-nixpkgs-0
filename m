From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-7.3-modules
Date: Fri, 30 Oct 2026 10:25:38 +0000
Message-ID: <578000.c6520463325@nixpkgs.nixlore.dev>
In-Reply-To: <578000@nixpkgs.nixlore.dev>
References: <578000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578000#issuecomment-6520463325
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>         So either I've got some more skill issues, or we can expect more Kernel module related Issues to be opened
>         In case future readers end up here via various web-searches, here are the errors that `xtables-addons` now be popping;
>         ```
>         structuredAttrs is enabled
>         created 185 symlinks in user environment
>         structuredAttrs is enabled
>         kernel version is 7.3.0
>         cat: updates/xt_condition.ko.cer: No such file or directory
>         ```

You will have to update the packaging of `xtables-addons`; see https://github.com/NixOS/nixpkgs/issues/575192.
