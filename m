From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Tue, 24 Mar 2026 22:15:53 +0000
Message-ID: <501959.c4121760084@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4121760084
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlamur Thank you for your reply.

@Mindavi I agree that it would be good to add a changelog entry.

Is it perhaps possible to emit a warning if `checkConfig` is `true` and `services.bind.zones.<name>.file` is set to a file path outside of the Nix store?
