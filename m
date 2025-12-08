From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.image-occlusion-enhanced: init at version 1.4.0
Date: Mon, 08 Dec 2025 22:40:25 +0000
Message-ID: <469111.c3629319086@nixpkgs.nixlore.dev>
In-Reply-To: <469111@nixpkgs.nixlore.dev>
References: <469111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469111#issuecomment-3629319086
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw I HIGHLY recommend that you branch off master when creating future PRs instead of committing onto master directly. 

`git checkout -b anki-occlusion-addon` or something and then do your work. 

Also, if you do that, you can just run `git pull --rebase origin master` to update your branch

Also, feel free to check out my guide to `git rebase` for the NixOS user: https://ethancedwards.com/blog/howto-git-rebase
