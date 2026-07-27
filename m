From: "hdgarrood" <hdgarrood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: may not send notifications on macos due to being unsigned
Date: Mon, 27 Jul 2026 10:56:36 +0000
Message-ID: <545211.c5090451927@nixpkgs.nixlore.dev>
In-Reply-To: <545211@nixpkgs.nixlore.dev>
References: <545211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545211#issuecomment-5090451927
X-GitHub-Login: hdgarrood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I run wezterm from ./result/bin I see the error, but if I run as open -W ./result/Applications/WezTerm.app, it seems to behave the same as Terminal (that is, nothing happens -- no error or output in either the parent or child process).

Ah, this could indeed be related to me running the binary directly instead of `open`-ing the .app bundle. I get the same behaviour as you when I do this, fwiw (i.e. no errors, but still no notifications).

If it helps, if I download the nightly bundle from https://wezterm.org/install/macos.html and I run the above `printf` command, I do get a notification, although I have to click on the time/date in the top right of the screen to be able to see it.
