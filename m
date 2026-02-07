From: "bravely-beep" <bravely-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scribus: Crashes immediately when launched through GNOME
Date: Sat, 07 Feb 2026 13:49:50 +0000
Message-ID: <487961.c3864538399@nixpkgs.nixlore.dev>
In-Reply-To: <487961@nixpkgs.nixlore.dev>
References: <487961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487961#issuecomment-3864538399
X-GitHub-Login: bravely-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running this with GNOME's `Alt + F2` launcher still causes the crash, with the same error logged.
```
bash -c "nix develop nixpkgs/nixpkgs-unstable#scribus -c scribus 2> scribus.log"
```
