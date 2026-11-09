From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: remove references from --version outputs to reduce closure size
Date: Mon, 09 Nov 2026 14:16:00 +0000
Message-ID: <582120.r5827111610@nixpkgs.nixlore.dev>
In-Reply-To: <582120@nixpkgs.nixlore.dev>
References: <582120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582120#pullrequestreview-5827111610
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built, tested with `pdns-recursor.tests` and checked the closure size goes from 573.4 to 257.3 MB.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
