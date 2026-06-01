From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: document `/dev/root` unavailability; provide migration steps
Date: Mon, 01 Jun 2026 09:15:20 +0000
Message-ID: <526310.c4591173721@nixpkgs.nixlore.dev>
In-Reply-To: <526310@nixpkgs.nixlore.dev>
References: <526310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526310#issuecomment-4591173721
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NotAShelf are you referring to my comment? There's a backward incompatibility section on that _other_ release notes page. Weirdly, it doesn't contain any systemd stage 1 init gotchas.

Yes, I'm referring to your comment but it just occurred to me that you're looking at the *Nixpkgs* changelogs. They're covered by the same "26.05 release" umbrella, but the [NixOS manual](https://nixos.org/manual/nixos/unstable/release-notes) covers primarily the *module* changes as opposed to packages and package sets in the Nixpkgs manual. Strictly speaking, Systemd stage 1 gotchas belong explicitly to the NixOS release manual. This PR targets the NixOS manual deliberately.
