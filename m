From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] home-assistant: 2026.2.3 -> 2026.3.1
Date: Wed, 04 Mar 2026 18:34:32 +0000
Message-ID: <496442.rc2885412682@nixpkgs.nixlore.dev>
In-Reply-To: <496442.rc2885406616@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev> <496442.rc2885406616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442#discussion_r2885412682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
> @@ -64,6 +64,9 @@
>      "default_config": [
>          "backup",
>      ],
> +    "frontend": [
> +        "aiogithubapi",

Never mind, it belongs in dependencies: https://github.com/home-assistant/core/blob/2026.3.0b4/pyproject.toml#L30
