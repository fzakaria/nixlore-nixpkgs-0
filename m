From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owntracks-frontend: init at 2.15.3
Date: Wed, 01 Apr 2026 20:21:17 +0000
Message-ID: <503243.c4172744854@nixpkgs.nixlore.dev>
In-Reply-To: <503243@nixpkgs.nixlore.dev>
References: <503243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503243#issuecomment-4172744854
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this package is just a collection of static HTML/CSS/JS files, so it doesn't make much sense to create a NixOS module for it.

Is my understanding off, that it's typically run in combination with the owntracks recorder app? If so, a shared module between them might be a good idea. That would also allow you to toggle the virtualHost definition with a simple enableNginx option or such.

Keeping usage documentation in multi-line comments at the top of the file isn't really conventional in nixpkgs. The manual would be the correct please if necessary, but I don't think this requires much explicit documentation if we stick a bit closer to existing conventions tbh.

 Please refer to contributing.md and/or other packages for further guidance.
