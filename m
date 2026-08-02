From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/firefox: add font rendering regression test
Date: Sun, 02 Aug 2026 00:53:15 +0000
Message-ID: <548283.rc3697102531@nixpkgs.nixlore.dev>
In-Reply-To: <548283.patch.015f9007e2ef@nixpkgs.nixlore.dev>
References: <548283@nixpkgs.nixlore.dev> <548283.patch.015f9007e2ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548283#discussion_r3697102531
X-GitHub-Login: copilot-pull-request-reviewer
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

Typo in the comment: the wrapper process name is typically ".firefox-wrapped" (or similar), not ".firefox-wrappe".
