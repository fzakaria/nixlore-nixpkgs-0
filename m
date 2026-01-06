From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: server failed to start
Date: Tue, 06 Jan 2026 18:26:15 +0000
Message-ID: <477256.c3715815500@nixpkgs.nixlore.dev>
In-Reply-To: <477256@nixpkgs.nixlore.dev>
References: <477256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477256#issuecomment-3715815500
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also unable to reproduce. I just did a full flake update and I don't get any errors.
Could you back up and remove everything in `~/.config/wivrn`? I wonder if it's a bad configuration file

Just a note, you don't need to restart after making changes to the WiVRn service, just start/restart that service: `systemctl --user restart wivrn.service`
