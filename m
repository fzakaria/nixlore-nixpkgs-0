From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Mon, 24 Nov 2025 15:41:57 +0000
Message-ID: <464392.c3571456229@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3571456229
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sure looks like this coincided with a `staging-next` -> `master` merge. There are a lot of apparmor updates, I wonder if one of them broke something: https://github.com/NixOS/nixpkgs/pull/461523/files. I'll build f04cb2ce24525ac95426ab0e0be99d785275d9bf and see if it's present there.
