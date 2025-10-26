From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma 6.5: Huge graphical distortions
Date: Sun, 26 Oct 2025 13:48:31 +0000
Message-ID: <454881.c3448560431@nixpkgs.nixlore.dev>
In-Reply-To: <454881@nixpkgs.nixlore.dev>
References: <454881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454881#issuecomment-3448560431
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end, it was a "me-issue".
After long hours of debugging, I narrowed it down to the **`Plugins` section of `~/.config/kwinrc`**. After clearing it out, everything went back to normal.
