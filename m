From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Tue, 21 Oct 2025 16:03:00 +0000
Message-ID: <453976.rc2448887158@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.e8d174411fa8@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.e8d174411fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2448887158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-http-message-signatures/default.nix b/pkgs/development/python-modules/requests-http-message-signatures/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pythonImportsCheck = [ "requests_http_message_signatures" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Request authentication plugin implementing IETF HTTP Message Signatures";
> +    homepage = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures";
> +    changelog = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures/-/blob/develop/CHANGELOG.md";

```suggestion
    changelog = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures/-/blob/${src.tag}/CHANGELOG.md";
```
