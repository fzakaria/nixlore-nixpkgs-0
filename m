From: "NeuralModder" <NeuralModder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-monochrome-emoji: revert #290052 to use the google web fonts API again
Date: Sat, 23 May 2026 00:18:17 +0000
Message-ID: <523161.c4523484353@nixpkgs.nixlore.dev>
In-Reply-To: <523161@nixpkgs.nixlore.dev>
References: <523161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523161#issuecomment-4523484353
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, this is quite interesting! I am a little unsure of this though, are these fonts.gstatic.com links stable? this _feels_ like the kind of link that might disappear on update.

[This link](http://fonts.gstatic.com/s/notoemoji/v47/bMrnmSyK7YY-MEu6aWjPDs-ar6uWaGWuob-r0jwvS-FGJCMY.ttf) from 2.75 years ago ([2023-09-27](https://github.com/NixOS/nixpkgs/blob/546c660ff673bb4e95af205fcbdade43a6e9abbe/pkgs/data/fonts/noto-fonts/noto-emoji.json#L17)) still works. So I don't think this is much of a concern.
