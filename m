From: "juliuskreutz" <juliuskreutz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hayase: init at 6.4.38
Date: Sat, 29 Nov 2025 00:01:41 +0000
Message-ID: <465960.c3590715121@nixpkgs.nixlore.dev>
In-Reply-To: <465960@nixpkgs.nixlore.dev>
References: <465960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465960#issuecomment-3590715121
X-GitHub-Login: juliuskreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I mind that too much, since it's not really different to any other unfree binary package (I do agree, that the license change is weird but they did kinda create a "new" application by changing the name to hayase).
The license and binary nature is also clearly documented in the meta.

If I'm not mistaken [this](https://github.com/hayase-app/electron) is the source code. The build process is not transparent but again not uncommon for binary packages.

I could try building it from source and changing this to hayase-bin maybe. Thoughts?
