From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add Language setting
Date: Tue, 13 Jan 2026 18:18:31 +0000
Message-ID: <479753.c3745735242@nixpkgs.nixlore.dev>
In-Reply-To: <479753@nixpkgs.nixlore.dev>
References: <479753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479753#issuecomment-3745735242
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it does, yes The main difference is that adding it here makes it means that one doesn't have to add this manually each launch and it also gives one an easy way to set a default for stuff like the desktop icon that is being generated during install.

For launching from the terminal you can add an alias in your `.bashrc` or a wrapper script in your PATH. For the desktop icon you can create a modified desktop entry in `$XDG_DATA_HOME/applications/` that will take precedence, see [Arch Wiki](https://wiki.archlinux.org/title/Desktop_entries#Modify_desktop_files).
