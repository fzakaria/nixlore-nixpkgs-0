From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ovito: crash on launching filechooser on gnome
Date: Mon, 06 Apr 2026 18:41:06 +0000
Message-ID: <507195.c4194265177@nixpkgs.nixlore.dev>
In-Reply-To: <507195@nixpkgs.nixlore.dev>
References: <507195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507195#issuecomment-4194265177
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you override the derivation and rebuild to use `wrapGAppsHook`?
