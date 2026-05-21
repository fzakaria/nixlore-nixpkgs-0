From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 7.1.24 -> 7.1.25
Date: Thu, 21 May 2026 19:33:16 +0000
Message-ID: <522721.c4512108015@nixpkgs.nixlore.dev>
In-Reply-To: <522721@nixpkgs.nixlore.dev>
References: <522721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522721#issuecomment-4512108015
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just need to run the `updateScript` provided by the derivation itself. `nix-update` accepts an argument to do this `-u` that will respect it instead of doing it the default way. 

> -u, --use-update-script
                        Use passthru.updateScript instead if possible

`nix-update --commit -u $1` is a alias i use that respects this. 

Please squash your commits.
