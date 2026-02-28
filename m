From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 4.3.3 -> 4.5.0.5
Date: Sat, 28 Feb 2026 17:35:57 +0000
Message-ID: <489172.rc2867691473@nixpkgs.nixlore.dev>
In-Reply-To: <489172.patch.4d8ee90ace0d@nixpkgs.nixlore.dev>
References: <489172@nixpkgs.nixlore.dev> <489172.patch.4d8ee90ace0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489172#discussion_r2867691473
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
> @@ -86,6 +88,20 @@ buildPythonApplication rec {
>      "tests/test_webui.py"
>    ];
>  
> +  disabledTests = [
> +    # Upstream bug: diskio plugin doesn't check if args is None before accessing attributes
> +    # Bug report: https://github.com/nicolargo/glances/issues/3429 issue number]

Comment has a stray closing bracket and extra wording ("issue number]") after the upstream bug link; please clean this up so the reference is unambiguous.
```suggestion
    # Bug report: https://github.com/nicolargo/glances/issues/3429
```
