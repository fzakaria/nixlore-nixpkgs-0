From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: systemd cannot introspect initrd units after `switch-root`
Date: Sat, 30 Aug 2025 19:57:36 +0000
Message-ID: <438691.c3239510699@nixpkgs.nixlore.dev>
In-Reply-To: <438691@nixpkgs.nixlore.dev>
References: <438691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438691#issuecomment-3239510699
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The state does get passed through. We have all this hoops to convince systemd to do just that . You can verify this by running `systemd-analyze` However it's a known systemd bug that this state is corrupted. This is  not our bug. Sorry.

https://github.com/systemd/systemd/issues/29010
