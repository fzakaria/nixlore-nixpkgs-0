From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-keyboard-configurator: build on darwin
Date: Thu, 11 Dec 2025 02:03:48 +0000
Message-ID: <468313.c3639712995@nixpkgs.nixlore.dev>
In-Reply-To: <468313@nixpkgs.nixlore.dev>
References: <468313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468313#issuecomment-3639712995
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa thanks for the suggestion, I tried `icnsutil` and it fixed this immediate problem.

There are more issues with their build system though. :( They assume homebrew (or MacPorts), common path for glib/gtk/icons, etc. I would need to patch half of [their `deploy.py` script](https://github.com/pop-os/keyboard-configurator/blob/2f774b2f57923691d8c325d420e46c23d047dc25/macos/deploy.py) to make the `.app` build work. Frankly I don't have patience or interest to do so for a one-off app.
