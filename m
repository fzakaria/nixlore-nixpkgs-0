From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 10 Mar 2026 10:40:02 +0000
Message-ID: <478109.rc2910845949@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867530576@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867530576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2910845949
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -71,6 +71,14 @@ in
>      boot.isNspawnContainer = true;
>  
>      assertions = [
> +      {
> +        assertion = config.specialisation == { };

Yes, I meant prohibiting setuid for interactive mode.

For the record, I don't see the connection between this discussion about setuid and the assertion in the code about specialisations.
