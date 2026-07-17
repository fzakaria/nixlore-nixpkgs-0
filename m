From: "brw" <brw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chatterino2: incorrect WM class on GNOME Wayland
Date: Fri, 17 Jul 2026 17:36:57 +0000
Message-ID: <542967.c5005849661@nixpkgs.nixlore.dev>
In-Reply-To: <542967@nixpkgs.nixlore.dev>
References: <542967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542967#issuecomment-5005849661
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh I was looking for that logic. Thanks! This looks like another case of `/proc/$PID/exe`/`argv[0]` being replaced by the wrapper like described in #150841?
