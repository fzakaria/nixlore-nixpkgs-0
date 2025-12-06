From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: modules-closure: allowMissing can be an array of module names
Date: Sat, 06 Dec 2025 13:05:59 +0000
Message-ID: <459594.c3620268679@nixpkgs.nixlore.dev>
In-Reply-To: <459594@nixpkgs.nixlore.dev>
References: <459594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459594#issuecomment-3620268679
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw I'm currently prototyping a different mechanism to handle kernel configs which would hopefully make the config available at eval-time (i.e. pushing the task that `generate-config.pl` is currently doing into some kind of update-script). That way we could exclude the modules in question in the luksroot module if `!CONFIG_CRYPTD` which would be my preferred solution.

I'm not giving any time guarantees though, so I won't be blocking this change (provided @jmbaur's concerns are addressed).
