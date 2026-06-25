From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-remote-desktop: Cannot enable remote login as gnome-remote-desktop-configuration service does not have pkenv in PATH
Date: Thu, 25 Jun 2026 21:31:46 +0000
Message-ID: <535360.c4804337066@nixpkgs.nixlore.dev>
In-Reply-To: <535360@nixpkgs.nixlore.dev>
References: <535360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535360#issuecomment-4804337066
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it will not be provided at a different path. If gnome-remote-desktop is not checking that path, then enabling polkit is not fixing it.
