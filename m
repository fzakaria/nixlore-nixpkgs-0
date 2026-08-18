From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Tue, 18 Aug 2026 11:12:05 +0000
Message-ID: <550073.rc3803500603@nixpkgs.nixlore.dev>
In-Reply-To: <550073.r4960341320@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.r4960341320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3803500603
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh b/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh

I still say this is an anti pattern and a misconfiguration. Did you ever pursue configuring the deps so they write to somewhere else instead?
