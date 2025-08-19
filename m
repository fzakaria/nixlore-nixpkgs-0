From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Modular services `configData` (`etc` subdir)
Date: Tue, 19 Aug 2025 21:15:15 +0000
Message-ID: <435060.r3133861900@nixpkgs.nixlore.dev>
In-Reply-To: <435060@nixpkgs.nixlore.dev>
References: <435060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435060#pullrequestreview-3133861900
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looked over the code, this seems helpful

a `reloadTriggers` option would pair with this well... otherwise module authors have to choose between "hard restart on config change" vs "never restart or reload on config change"

maybe this can be added in a future PR

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
