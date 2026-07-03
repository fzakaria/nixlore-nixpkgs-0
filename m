From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Fri, 03 Jul 2026 10:49:48 +0000
Message-ID: <538078.c4875392903@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-4875392903
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usual use-case is to allow people to have their Nextcloud at e.g. `/mnt/nextcloud`, where their NAS is mounted. However, a necessary prerequisite is that this patch exists including the mount[1].

Can you elaborate what your use-case is? Because I'd say it's fair to expect the directory to exist. And honestly, I don't see any other use-case to have a non-standard home directory. In other words, if that's your what you're trying to achieve, can you elaborate why you're not just using /var/lib/nextcloud, please?

[1] Personally, I regret having accepted that patch given the amount of support this brings. If I were to revisit, I'd tell people to use bind-mounts inside /var/lib/nextcloud.
