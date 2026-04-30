From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm_1_9: 1.9.2 -> 1.9.3, kanidm_1_8: mark insecure, kanidm_1_7: drop
Date: Thu, 30 Apr 2026 07:41:40 +0000
Message-ID: <514939.r4203331512@nixpkgs.nixlore.dev>
In-Reply-To: <514939@nixpkgs.nixlore.dev>
References: <514939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514939#pullrequestreview-4203331512
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM apart from the mentioned change.

Generally i think it would've been better to only do the 1.9.2 -> 1.9.3 in this PR due to it being a security update. Also this now can't be backported with the bot because the 1.7 drop shouldn't propagate to nixos-25.11 which usually prolongs changes at least just a bit. 🙈

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
