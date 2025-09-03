From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pgcli
Date: Wed, 03 Sep 2025 11:18:45 +0000
Message-ID: <439812.c3248816813@nixpkgs.nixlore.dev>
In-Reply-To: <439812@nixpkgs.nixlore.dev>
References: <439812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439812#issuecomment-3248816813
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround is to override the package to set `doCheck` to false.
