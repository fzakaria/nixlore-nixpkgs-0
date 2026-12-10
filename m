From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Thu, 10 Dec 2026 06:49:01 +0000
Message-ID: <599253.rc4868566036@nixpkgs.nixlore.dev>
In-Reply-To: <599253.rc4859233540@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.rc4859233540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4868566036
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = {
> +    description = "WebRTC-based secure tunneling for Keeper PAM";
> +    homepage = "https://pypi.org/project/keeper-pam-webrtc-rs/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ delafthi ];
> +  };
> +})

I disagree. That's not really a changelog and wouldn't help anyone.
