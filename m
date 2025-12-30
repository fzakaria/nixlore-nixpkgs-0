From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing panel icons
Date: Tue, 30 Dec 2025 20:12:02 +0000
Message-ID: <470057.c3700413351@nixpkgs.nixlore.dev>
In-Reply-To: <470057@nixpkgs.nixlore.dev>
References: <470057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470057#issuecomment-3700413351
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 Thanks for taking the time to look into this! Also `gcfeederd` does use `tray-icon` but despite that I am still running into this issue. I'm working on a rewrite with Linux support mostly on the `linux-daemon` branch, what my NixOS config is building, while the old program is the `gcfeeder` crate which I'm holding onto as-is until I find the time to rework the UI code.
https://github.com/Sirius902/gcfeeder/blob/6b157c7e56e8b1c28f1f72b5e0ac49ea48fe3cad/crates/gcfeederd/Cargo.toml#L29

EDIT:
Here's where I set the icon if that helps.
https://github.com/Sirius902/gcfeeder/blob/6b157c7e56e8b1c28f1f72b5e0ac49ea48fe3cad/crates/gcfeederd/src/services/tray.rs#L88-L91
