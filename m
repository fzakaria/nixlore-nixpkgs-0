From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Thu, 30 Jul 2026 14:43:02 +0000
Message-ID: <545903.c5132285731@nixpkgs.nixlore.dev>
In-Reply-To: <545903@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#issuecomment-5132285731
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin sorry it took me this long to reply to your review comments. I update the PR to much improve the structure of this section of the README. I gave each known _updater_ Nix function a `####` header, and I added more header based structure to other parts of the file. Now `nix-update-script` should not be given more attention and privilege over other updaters. I will find your help useful though, for filling the gaps for the updaters I am not familiar with yet. These include `unstableGitUpdater` of course.
