From: "Erithax" <Erithax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Tue, 01 Dec 2026 22:18:08 +0000
Message-ID: <552103.c7327581483@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7327581483
X-GitHub-Login: Erithax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That does sound more like an upstream / stalwart-cli issue than anyting with this PR, no? I can't see how that would come from the service we provide. Does restarting stalwart without re-running the provisioning script also remove the api key?

No, running `systemctl restart stalwart` preserves the key, but running `systemctl restart stalwart-provision` _does_ remove it...
