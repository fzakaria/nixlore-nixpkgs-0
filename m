From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: do not conditionalize on console.
Date: Sat, 17 Jan 2026 14:28:38 +0000
Message-ID: <480686.c3763919697@nixpkgs.nixlore.dev>
In-Reply-To: <480686@nixpkgs.nixlore.dev>
References: <480686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480686#issuecomment-3763919697
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure this is correct.  Honestly I think for clarification we should re-name `console.enable` to `vconsole-setup.enable` or something to avoid these confusions
