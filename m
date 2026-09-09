From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 09 Sep 2026 05:04:20 +0000
Message-ID: <552103.c5596106083@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-5596106083
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x57e11a:

> question: why does the stalwart module have its own stateVersion? is there a reason not to read the system state version?

From what I have seen in other discussions, it's generally frowned upon to rely on `system.stateVersion` in nixpkgs. The stateVersion never changes from initial install, so it's a poor way to gate/guard functionality in a nixos module.
