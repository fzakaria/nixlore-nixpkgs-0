From: "hdgarrood" <hdgarrood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: may not send notifications on macos due to being unsigned
Date: Mon, 27 Jul 2026 10:54:47 +0000
Message-ID: <545211.c5090436113@nixpkgs.nixlore.dev>
In-Reply-To: <545211@nixpkgs.nixlore.dev>
References: <545211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545211#issuecomment-5090436113
X-GitHub-Login: hdgarrood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is printf "\e]777;notify;%s;%s\e\\" "title" "body" supposed to do?

see: https://wezterm.org/config/lua/config/notification_handling.html

> The following escape sequences will generate a toast notification:
> $ printf "\e]777;notify;%s;%s\e\\" "title" "body"
> $ printf "\e]9;%s\e\\" "hello there"

As far as I know this is wezterm-specific, I wouldn't expect it to work in Terminal.
