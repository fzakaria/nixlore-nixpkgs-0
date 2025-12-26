From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing panel icons
Date: Fri, 26 Dec 2025 21:01:32 +0000
Message-ID: <470057.c3693362257@nixpkgs.nixlore.dev>
In-Reply-To: <470057@nixpkgs.nixlore.dev>
References: <470057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470057#issuecomment-3693362257
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm relatively confident this is not actually a COSMIC bug and that the new behavior is the more correct one (although it should probably show a default icon in situations like this?). Should we close this issue?~~

Actually, this might have been an unintended side effect of https://github.com/pop-os/cosmic-applets/commit/d04314957ba586cf6f74e2f094dabe8bffd0f50e / https://github.com/pop-os/cosmic-applets/commit/08c71575558c4c231e2a136120cf90c9ec8fb932. There's https://github.com/pop-os/cosmic-applets/issues/917 for there being no default icon, and I've opened https://github.com/pop-os/cosmic-applets/issues/1222.
