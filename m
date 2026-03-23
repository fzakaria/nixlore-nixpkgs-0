From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudoku: init at 1.6.1
Date: Mon, 23 Mar 2026 15:44:04 +0000
Message-ID: <501608.c4111625053@nixpkgs.nixlore.dev>
In-Reply-To: <501608@nixpkgs.nixlore.dev>
References: <501608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501608#issuecomment-4111625053
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It is preferred to use `tag` instead of `rev` when fetching from a Git tag. 👍 You also added no maintainers.
> 
> The package has `teams = [ lib.teams.gnome-circle ];` which is used as a replacement for adding a maintainer here. The whole team will be notified and responsible for package updates. Using `tag` over `rev` can be used instead but doesn't change anything on the technical side.

Alright thank you that makes sense for the team part. I just thought it would be better to use `tag` because using tag makes the intent clearer.
