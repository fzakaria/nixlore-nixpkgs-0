From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/drupal: database config doesn't map to anything meaningful
Date: Fri, 08 Aug 2025 18:47:37 +0000
Message-ID: <431839.c3168994778@nixpkgs.nixlore.dev>
In-Reply-To: <431839@nixpkgs.nixlore.dev>
References: <431839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431839#issuecomment-3168994778
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened an issue in [Drupal core](https://www.drupal.org/project/drupal/issues/3540514) since this looks unreported.

I also realized we could do something like use a php script to trigger a non-interactive install, so call that option 5.

The trick, it would appear, would be to modify the install form itself to be a little smarter. However, that would require it to get fairly granular in checking every database setting, or, at the very least, making sure that the site can connect to the database defined in `settings.php` before prompting the user to configure it.
