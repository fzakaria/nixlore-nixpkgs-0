From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/drupal: passthru tests failure, settings.php isn't writeable
Date: Mon, 23 Nov 2026 01:22:44 +0000
Message-ID: <591849.c7089095099@nixpkgs.nixlore.dev>
In-Reply-To: <591849@nixpkgs.nixlore.dev>
References: <591849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591849#issuecomment-7089095099
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OR: everything else is immutible except for the uploaded user files and file cache. Everything else be damned. You'd need an existing git repo with an already existing settings file and a database to get the website to work, though, which means you can't test the build system directly unless you have that stuff on hand. And at that point your database credentials are either exposed or should also be defined in your nix environment.

Tradeoffs... tradeoffs...

Ugh. You can't just skip all the complexity and have a working drupal... There are a very specific set of steps you need to follow to get the system up and running, and Drupal will make skipping any of them your problem.

idk

Maybe I should just fix the settings file and stop grousing 🙃
