From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Thu, 16 Apr 2026 16:30:48 +0000
Message-ID: <510420.c4261717154@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420#issuecomment-4261717154
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @marcin-serwin If you're going to deprecate `commandLineArgs`, you should
> 
> 1. do it globally (lots of packages have such an option), and

Why?

> 2. provide a replacement solution that doesn't require a lot more code.

Replacements are suggested in the warning message. Depending on your needs, simply adding 
```bash
alias signal-desktop="signal-desktop --some-flag --other-flag"
```
to your `.bashrc` may be sufficient.

---

> Feel free to revert the change on 25.11 since it's a breaking one (and shouldn't have been backported) but the change is fine.

Does it really break anything? This change only adds a warning  so I thought it's safe to backport.
