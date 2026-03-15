From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix error when sendmail is not configured and zed is enabled
Date: Sun, 15 Mar 2026 17:51:25 +0000
Message-ID: <472235.c4063500528@nixpkgs.nixlore.dev>
In-Reply-To: <472235@nixpkgs.nixlore.dev>
References: <472235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472235#issuecomment-4063500528
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nevermind, this was a desktop configuration that does not actually need to send mail but shares configuration with some servers, which do have the wrapper stuff set somewhere.
