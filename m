From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/containers: localAddress blocks gateway configuration (no internet in container)
Date: Sun, 12 Apr 2026 21:20:09 +0000
Message-ID: <509247.c4232769207@nixpkgs.nixlore.dev>
In-Reply-To: <509247@nixpkgs.nixlore.dev>
References: <509247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509247#issuecomment-4232769207
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was likely caused by https://github.com/NixOS/nixpkgs/pull/481473, because https://github.com/NixOS/nixpkgs/pull/435781 wasn't merged in the nixpkgs revision reported by the original issue (4c1018d).
