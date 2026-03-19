From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rizu: init at 0-unstable-2026-11-02
Date: Thu, 19 Mar 2026 15:19:08 +0000
Message-ID: <501068.c4090883201@nixpkgs.nixlore.dev>
In-Reply-To: <501068@nixpkgs.nixlore.dev>
References: <501068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501068#issuecomment-4090883201
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the contributions.
It's a huge PR and I would like to merge some of the more generic dependencies before commenting on rizu itself.
Could you:
- make a PR with only lsqlite3 / utf8 / md5 that are generic enough that they can be maintained by the lua team  ?
- make another PR with the other dependencies adding yourself as a maintainer (last column of the .csv file).
- once these are merged, we can rebase this and review it more carefully.
