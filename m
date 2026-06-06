From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Sat, 06 Jun 2026 06:26:30 +0000
Message-ID: <441904.rc3366818175@nixpkgs.nixlore.dev>
In-Reply-To: <441904.rc3365428981@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev> <441904.rc3365428981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#discussion_r3366818175
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsertrix-crawler/package.nix b/pkgs/by-name/br/browsertrix-crawler/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +          x11vnc
> +          xvfb
> +        ]
> +      } \
> +      --set BROWSER_BIN ${lib.getExe google-chrome} \
> +      --set BROWSER_VERSION ${google-chrome.version} \
> +      --set-default GEOMETRY "1360x1020x16" \
> +      --set-default VNC_PASS "vncpassw0rd!" \

After review of upstream your understanding is correct it stays local and never gets exposed so I see no reason to change it Thank You for the clarification
