From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Thu, 28 Aug 2025 09:12:56 +0000
Message-ID: <436651.c3232641661@nixpkgs.nixlore.dev>
In-Reply-To: <436651@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#issuecomment-3232641661
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, do you agree that services.homebox.environment would be a better fit for the option name as opposed to services.homebox.settings, considering what we are actually doing with this option? I changed this as well now, but if you disagree I will revert that.

Unless and until there is an actual configuration file being read by the service, I think using `settings` makes sense here, and is a pattern that holds for other modules (e.g: `services.paperless.settings`).
