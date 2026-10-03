From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sat, 03 Oct 2026 04:15:08 +0000
Message-ID: <559244.c5965428287@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5965428287
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Skyb0rg007 Oh, that's the initrd list, right. Good catch. Yea, I mean I guess that socket is probably not very important in initrd but it is indeed broken right now; the generated initrd's `/etc/systemd/system/systemd-udevd-control.socket` is a broken link.
