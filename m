From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaytreesave: init at 0.4.0
Date: Fri, 03 Apr 2026 23:56:05 +0000
Message-ID: <502949.c4185707104@nixpkgs.nixlore.dev>
In-Reply-To: <502949@nixpkgs.nixlore.dev>
References: <502949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502949#issuecomment-4185707104
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how am I supposed to report bugs ?

I'd imagine the maintainer has some reason for turning off issues. Maybe they were being brigaded, maybe they only want contributions as pull requests.

> using sway

The killings processes behavior is intended I believe. So you don't end up with duplicate windows.
Haven't looked closely enough at the code to know why nothing is launched for you, could be a mismatch between app-id and the command used to spawn the app - if you use flatpaks this is likely. In any case you're welcome to try and fix it and submit a pull upstream.
