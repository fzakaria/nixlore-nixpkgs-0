From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: sets `GDK_BACKEND=x11` by default
Date: Sat, 10 Oct 2026 03:23:35 +0000
Message-ID: <562979.c6093266221@nixpkgs.nixlore.dev>
In-Reply-To: <562979@nixpkgs.nixlore.dev>
References: <562979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562979#issuecomment-6093266221
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eaves-dropper unless im misreading your comment on my rereading, I think I see (at least one) issue, if you mean your GDK_BACKEND setting. `Xwayland` is not an accepted value, I get a similar error as you if I try it.

https://docs.gtk.org/gtk3/running.html explains the environment variables possible and the values they can take, and the comma separated syntax is what I wanted to try to take advantage of.
