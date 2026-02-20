From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Fri, 20 Feb 2026 00:39:04 +0000
Message-ID: <491672.c3930934715@nixpkgs.nixlore.dev>
In-Reply-To: <491672@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#issuecomment-3930934715
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the new commits, I just wanted to protest that we should try to do without checking in `Gemfile{,.lock,.modules}` but now I'm seeing  that these files aren't even referenced in the package? Am I looking at this correctly?

Better yet, I've found a package, doing without a Gemfile, but building on hydra: https://github.com/NixOS/nixpkgs/tree/d021ee890ce922ca9f48419ef97c7fd0840fbf54/pkgs/by-name/va/vagrant
