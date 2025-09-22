From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.8.1 -> 1.9.2
Date: Mon, 22 Sep 2025 01:56:34 +0000
Message-ID: <443695.r3250328707@nixpkgs.nixlore.dev>
In-Reply-To: <443695@nixpkgs.nixlore.dev>
References: <443695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443695#pullrequestreview-3250328707
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not aware of a great way to avoid that sandboxing issue. It's not uncommon (see https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22%2Fetc%2Fprotocols%22+darwin&type=code), and the other way to avoid it seems to be a patch, so that may be a possibility. But simply disabling the tests on Darwin seems to also be a common fix.

In any case, LGTM.

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
