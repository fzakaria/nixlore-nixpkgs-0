From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Sat, 25 Apr 2026 17:44:26 +0000
Message-ID: <513348.c4320205908@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4320205908
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this, @thiagokokada, what's the performance like when you process the manpage directly with groff 1.24.0, e.g.:

```bash
time groff -Tascii -man $PATH_TO/configuration.nix.5 > /dev/null
```
