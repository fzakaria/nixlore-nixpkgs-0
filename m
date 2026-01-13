From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add Language setting
Date: Tue, 13 Jan 2026 18:55:20 +0000
Message-ID: <479753.c3745883605@nixpkgs.nixlore.dev>
In-Reply-To: <479753@nixpkgs.nixlore.dev>
References: <479753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479753#issuecomment-3745883605
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For launching from the terminal you can add an alias in your `.bashrc` or a wrapper script in your PATH. For the desktop icon you can create a modified desktop entry in `$XDG_DATA_HOME/applications/` that will take precedence, see [Arch Wiki](https://wiki.archlinux.org/title/Desktop_entries#Modify_desktop_files).

Very valid and I currently already do that.
It would be a lot nicer and prettier to have the option of an override in the signal-desktop package itself, though. Plus maintaining this should honestly be no effort and I'd be happy to take care of that should any issues arise.

One of the things I really enjoy about NixOS is how many things can easily be abstracted away for the end user and this seems to be one of the opportunities to do exactly that in regards to this task, to give you my main reasons for adding these two lines. :D
