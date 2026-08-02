From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/firefox: add font rendering regression test
Date: Sun, 02 Aug 2026 00:54:17 +0000
Message-ID: <548283.rc3697106646@nixpkgs.nixlore.dev>
In-Reply-To: <548283.rc3697102531@nixpkgs.nixlore.dev>
References: <548283@nixpkgs.nixlore.dev> <548283.rc3697102531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548283#discussion_r3697106646
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefox/font-rendering.nix b/nixos/tests/firefox/font-rendering.nix
> @@ -0,0 +1,79 @@
> [...]
> +      '';
> +    };
> +  enableOCR = true;
> +  testScript = ''
> +    @polling_condition
> +    def firefox_running():
> +      "check that firefox is running"
> +      # pgrep without -x because /proc/*/comm can be either "firefox" or ".firefox-wrappe", depending on the exact package used

typo is by design because comm is at max 15 chars long
