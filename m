From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: Fix Krokiet GUI startup on Wayland
Date: Fri, 27 Feb 2026 11:14:19 +0000
Message-ID: <487201.c3972324622@nixpkgs.nixlore.dev>
In-Reply-To: <487201@nixpkgs.nixlore.dev>
References: <487201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487201#issuecomment-3972324622
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we do these changes on Linux only?

You've predicted an issue it appears! As this PR pulls in Wayland as a dependency and doesn't exclude/scope it down to not include Darwin, this will cause failed builds. I'll open an issue about this in a second and if someone doesn't beat me to it, I'll get a PR in this weekend to resolve this.

edit note: sorry had just woken up and now realised my comment wasn't that understandable.
