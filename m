From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 4.3.3 -> 4.5.0.5
Date: Sat, 28 Feb 2026 17:35:57 +0000
Message-ID: <489172.rc2867691475@nixpkgs.nixlore.dev>
In-Reply-To: <489172.patch.4d8ee90ace0d@nixpkgs.nixlore.dev>
References: <489172@nixpkgs.nixlore.dev> <489172.patch.4d8ee90ace0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489172#discussion_r2867691475
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
> @@ -86,6 +88,20 @@ buildPythonApplication rec {
> [...]
> +    # Bug report: https://github.com/nicolargo/glances/issues/3429 issue number]
> +    "test_msg_curse_returns_list"
> +    "test_msg_curse_with_max_width"
> +    # Network test expects visible network interfaces
> +    # Default config hides loopback and interfaces without IP (glances.conf)
> +    # In Nix sandbox environment, this results in zero visible interfaces
> +    "test_glances_api_plugin_network"
> +    # Test always returnes 3 plugin updates, but needs >=5 to not fail

Typo in comment: "returnes" should be "returns".
```suggestion
    # Test always returns 3 plugin updates, but needs >=5 to not fail
```
