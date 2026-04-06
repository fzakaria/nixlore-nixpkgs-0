From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ovito: crash on launching filechooser on gnome
Date: Mon, 06 Apr 2026 13:44:47 +0000
Message-ID: <507195.c4192576126@nixpkgs.nixlore.dev>
In-Reply-To: <507195@nixpkgs.nixlore.dev>
References: <507195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507195#issuecomment-4192576126
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another useful thing to do, would be to dump the environment it is getting when launched from the desktop (e.g., wrap it with a shell script that does a `declare -p > ~/ovito-env` before execing it and add this to the desktop by creating a `ovito-env.desktop` file in ~/.local/share/application` to launch it). Then source this and launch it from the terminal. If it crashes delete blocks of line from it and repeat until you find out which environment setting triggers the issue.
