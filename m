From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm should use systemd-userdbd
Date: Wed, 13 May 2026 15:36:30 +0000
Message-ID: <458058.c4442680857@nixpkgs.nixlore.dev>
In-Reply-To: <458058@nixpkgs.nixlore.dev>
References: <458058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458058#issuecomment-4442680857
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it might be worth a try to just change our greeter users home directories to be in the same place.

wow that also works, but hadn't occurred to me. thanks. 😄 

and what you said about migrating from /etc/passwd to nss-systemd is what we'll do long-term, as i understand it, it'd just be too rushed before the release.
