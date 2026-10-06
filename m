From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: retain gcroots while qemu is running
Date: Tue, 06 Oct 2026 17:09:02 +0000
Message-ID: <440579.c6021431859@nixpkgs.nixlore.dev>
In-Reply-To: <440579@nixpkgs.nixlore.dev>
References: <440579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440579#issuecomment-6021431859
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nitpick: Have you considered an alternative where the script initialize its own temproots and destroy after the end of the script? There's semi public APIs for this sort of work. An environment variable works equally (only for Lix).
