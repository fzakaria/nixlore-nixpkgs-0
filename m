From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Thu, 24 Jul 2025 12:18:33 +0000
Message-ID: <427541.r3051263152@nixpkgs.nixlore.dev>
In-Reply-To: <427541@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#pullrequestreview-3051263152
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense as an alternative proposal to modify `services.displayManager.sessionData.wrapper` to honour `XDG_SESSION_TYPE = tty` and simply skip the output redirection and xrdb and compose setup?
