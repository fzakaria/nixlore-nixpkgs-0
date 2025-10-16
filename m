From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dinixMinimal
Date: Thu, 16 Oct 2025 00:35:25 +0000
Message-ID: <452304.c3408734283@nixpkgs.nixlore.dev>
In-Reply-To: <452304@nixpkgs.nixlore.dev>
References: <452304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452304#issuecomment-3408734283
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @Lillecarl thanks for the PR! i noticed the CI was failing on code formatting... :sweat_smile: so i took the liberty of fixing that for you, as well as making your commits follow the expected messaging style

i looked at `dinit` again and what specifically we are using `util-linux` for and realized there should be no reason to actually use `util-linux` at all... so let's just make `util-linuxMinimal` the only value if that works for you

---

of course if i have overstepped by pushing to your branch please feel free to force push back whatever you like :bowing_man:

let me know what you think - thanks!
