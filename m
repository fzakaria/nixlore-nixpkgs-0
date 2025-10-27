From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Mon, 27 Oct 2025 18:51:02 +0000
Message-ID: <426290.c3452819624@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#issuecomment-3452819624
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think so. That sounds way too generalized for me. Just because upstream has an opinion on something, that does not mean that this is the correct way to do things

Our default assumption is that upstream knows what they're doing. If it weren't, we wouldn't be packaging their software. We take this approach for all kinds of things, e.g. we generally prefer using upstream's systemd units with the `systemd.packages` option or their udev rules with `services.udev.packages`. The upstream is likely the one most familiar with what will work for their software, and the existence of such files upstream is a strong indicator that they have put the most consideration into crafting them.
