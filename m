From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: old notification config files aren't removed
Date: Mon, 10 Nov 2025 10:51:42 +0000
Message-ID: <458206.c3510827153@nixpkgs.nixlore.dev>
In-Reply-To: <458206@nixpkgs.nixlore.dev>
References: <458206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458206#issuecomment-3510827153
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@TornaxO7](https://github.com/TornaxO7) Is there any reason why the module uses tmpfiles for these files rather than `environment.etc`?

I didn't knew about `environment.etc` https://tornaxo7.de/emojis/hideThePain.png

> The latter seems like the intended way to do config files like these

Hm... ok. I'll look into other packages if they used it but it sounds reasonable.
