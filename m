From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-component.hochwasserportal: init at 1.0.8
Date: Mon, 20 Jul 2026 09:18:16 +0000
Message-ID: <542228.rc3613191802@nixpkgs.nixlore.dev>
In-Reply-To: <542228.rc3608795488@nixpkgs.nixlore.dev>
References: <542228@nixpkgs.nixlore.dev> <542228.rc3608795488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542228#discussion_r3613191802
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest-homeassistant-custom-component
> +  ];
> +
> +  #skip phases with nothing to do
> +  dontConfigure = true;

Thx for your help. I have applied the suggested changes
