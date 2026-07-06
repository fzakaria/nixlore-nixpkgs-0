From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix vsce-sign integrity check
Date: Mon, 06 Jul 2026 08:15:16 +0000
Message-ID: <537736.c4890569430@nixpkgs.nixlore.dev>
In-Reply-To: <537736@nixpkgs.nixlore.dev>
References: <537736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537736#issuecomment-4890569430
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @K900 That's typical in NixOS nowadays; most maintainers are gone from my experience.

I think we need a better maintainer system. The AUR has some pretty good handover and reporting methods. I think it won't even be that hard to do it if we just added this to the bot. It can simply count how when was the last time a maintainer has interacted with the package in any way, comments or commits. If a maintainer has not commented or committed for a pkg for a while they will be removed. I think the rules have to be a bit loose such as allowing comments or super maintainers like K900 or Sandro will probably be removed pretty quick as they usually merge others not create their own.
