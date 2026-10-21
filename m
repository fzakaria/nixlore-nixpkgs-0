From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vouch-proxy: init
Date: Wed, 21 Oct 2026 08:01:51 +0000
Message-ID: <576030.rc4334396518@nixpkgs.nixlore.dev>
In-Reply-To: <576030.rc4331670156@nixpkgs.nixlore.dev>
References: <576030@nixpkgs.nixlore.dev> <576030.rc4331670156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576030#discussion_r4334396518
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vouch-proxy.nix b/nixos/modules/services/security/vouch-proxy.nix
> @@ -0,0 +1,276 @@
> [...]
> +              auth_request_set $auth_resp_err $upstream_http_x_vouch_err;
> +              auth_request_set $auth_resp_failcount $upstream_http_x_vouch_failcount;
> +            '';
> +          };
> +        };
> +      }) cfg.clients
> +    );
> +  };

I had to add myself to maintainer-list.nix too, but looks like it's fine now.
