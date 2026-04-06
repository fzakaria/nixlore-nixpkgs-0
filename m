From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Mon, 06 Apr 2026 22:57:31 +0000
Message-ID: <507286.c4195457657@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4195457657
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contanki controller configuration is very complicated and is mostly done through the gui, the addon will crash without a writable user_files, if it does, how do we expect the user to configure it. Manually write 100+ lines long json config that has no documentation?

My current config is [here](https://github.com/hey2022/dotfiles/blob/main/home%2Fprograms%2Fanki%2Fuser-files%2Fanki-contanki%2Fprofiles%2F8bitdo-micro) as an example, it has very little to no human readability with all the button ids being unknown. I don't think it should be manually modified.
