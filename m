From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: nixos/systemd/user requires linger enabled
Date: Wed, 10 Dec 2025 06:16:40 +0000
Message-ID: <469258.c3635563613@nixpkgs.nixlore.dev>
In-Reply-To: <469258@nixpkgs.nixlore.dev>
References: <469258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469258#issuecomment-3635563613
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree, not every piece of software makes sense to document in the (already bloated) NixOS manual. Systemd should document systemd behaviour (and they already do). Also, the error message comes from dbus code, not nixpkgs.

If this should be documented anywhere, it'd best go in wiki.nixos.org... where it's already documented: https://wiki.nixos.org/wiki/Systemd/User_Services#Keeping_user_services_running_after_logout
