From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: use electron_36
Date: Wed, 17 Sep 2025 18:12:30 +0000
Message-ID: <442657.c3304073265@nixpkgs.nixlore.dev>
In-Reply-To: <442657@nixpkgs.nixlore.dev>
References: <442657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442657#issuecomment-3304073265
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think just using a newer Electron won't work, because the app is compiled against a specific version. I could however try backporting the source build without bumping the package version. If that turns out not to be trivial, I would rather mark the package as insecure tho. Is it okay to ping you for a review on a follow up PR? :)
