From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/getty: getty no longer shows /etc/issue
Date: Mon, 27 Apr 2026 18:29:09 +0000
Message-ID: <514060.c4329489671@nixpkgs.nixlore.dev>
In-Reply-To: <514060@nixpkgs.nixlore.dev>
References: <514060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514060#issuecomment-4329489671
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I think this was caused by an update of util-linux, I'm looking into it.

yeah strace doesn't show /etc/issue being read by getty at all. oh you already figured it out noice
