From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: cleanup
Date: Thu, 02 Oct 2025 23:51:28 +0000
Message-ID: <448060.rc2400412837@nixpkgs.nixlore.dev>
In-Reply-To: <448060.patch.0afff2b7a715@nixpkgs.nixlore.dev>
References: <448060@nixpkgs.nixlore.dev> <448060.patch.0afff2b7a715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448060#discussion_r2400412837
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -226,58 +228,61 @@ in
>              4. Restart sssd systemd service: sudo systemctl restart sssd
>  
>          EOF
> +        # let service fail, to raise awaitness

Is this what you meant?

```suggestion
        # let service fail, to raise awareness
```
