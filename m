From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdarr-node: Missing CCExtractor
Date: Fri, 03 Apr 2026 13:07:45 +0000
Message-ID: <505669.c4183406307@nixpkgs.nixlore.dev>
In-Reply-To: <505669@nixpkgs.nixlore.dev>
References: <505669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505669#issuecomment-4183406307
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, before I build the node against your branch, I changed the node json config file manually. I changed the _serverIP_ and _pathTranslators_ to values that are wrong and not in the nix configuration.

After the build against your branch, I observed that the _serverIP_ are the correct one. The _pathTranslators_ doesn't change.

Also, as I was on the master branch, I set _priority_ in the tdarr nix config. This worked well, only as a hint. As you wrote that the json config get overwritten by tdarr.
