From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beszel: Beszel Hub doesn't collect S.M.A.R.T. data
Date: Fri, 24 Apr 2026 13:03:52 +0000
Message-ID: <512864.c4313404126@nixpkgs.nixlore.dev>
In-Reply-To: <512864@nixpkgs.nixlore.dev>
References: <512864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512864#issuecomment-4313404126
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Enable Beszel Agent:
> ```nix
>  services.beszel.agent = {
>     enable = true;
>     environment = {
>       HUB_URL = "http://127.0.0.1:8905";
>       TOKEN = "[... fill in from the Beszel Hub ...]";
>       KEY = "[... fill in from the Beszel Hub ...]";
>     };
> ```

@krystianhub have you enabled `smartmon` on the agent side?
It is opt-in, since it can have a negative impact on HDD idle time.

[services.beszel.agent.smartmon.enable](https://search.nixos.org/options?channel=unstable&include_modular_service_options=1&include_nixos_options=1&query=services.beszel.agent&show=option:services.beszel.agent.smartmon.enable)
