From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: Fix registration token generation
Date: Thu, 11 Dec 2025 02:12:19 +0000
Message-ID: <451500.c3639735197@nixpkgs.nixlore.dev>
In-Reply-To: <451500@nixpkgs.nixlore.dev>
References: <451500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451500#issuecomment-3639735197
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mistyttm nitpick to be fixed maybe on a future version bump or similar: you should use the `default_token` variable you introduced also whenever you are setting these `as_token`and `hs_token` defaults: https://github.com/NixOS/nixpkgs/blob/56c628813ce3e02074d88491bf086669d4cfda1c/nixos/modules/services/matrix/mautrix-discord.nix#L97
That's what I meant with an earlier comment. This would help future proof your current approach even more.
