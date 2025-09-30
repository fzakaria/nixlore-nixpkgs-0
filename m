From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/switch: can't switch system using root account after #442756
Date: Tue, 30 Sep 2025 06:53:48 +0000
Message-ID: <447360.c3350243203@nixpkgs.nixlore.dev>
In-Reply-To: <447360@nixpkgs.nixlore.dev>
References: <447360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447360#issuecomment-3350243203
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know of anything "special" in your NixOS configuration that I could try reproducing the error with? Anything that would want to restart the systemd user manager?

Here's some private things in my config. If @beviu need, I can give you my repo access without these private things. Please contact me via my e-mail (You can get it via my commit message).

> It looks like this only happens when sudo-ing in the remote machine with `--ask-sudo-password`

I encounter it when I use root account to switch system. But the problem disappear when I use `sudo` or use `--target-host` with `--sudo`. I think the situation you described is another possible triggering scenario.
