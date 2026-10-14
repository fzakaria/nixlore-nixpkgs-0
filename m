From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:20:47 +0000
Message-ID: <506976.rc4270095731@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4270095731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
> @@ -0,0 +1,536 @@
> [...]
> +      '';
> +      description = ''
> +        Declarative Gradient state, written as JSON to the server's state file. The
> +        [Gradient repository](https://github.com/wavelens/gradient) documents the available fields.
> +        Fields naming an entry, such as `name`, `username` and `display_name`, default to its
> +        attribute name. Files in `password_file`, `private_key_file`, `signing_key_file`, `key_file`,
> +        `token_file`, `secret_file`, `access_token_file` and the secret files of task actions become
> +        systemd credentials of the server.

```suggestion
        Declarative Gradient state, written as JSON to the server's state file.
        The [Gradient repository](https://github.com/wavelens/gradient) documents the available fields.
        Fields naming an entry, such as `name`, `username` and `display_name`, default to its attribute name.
        Files in `password_file`, `private_key_file`, `signing_key_file`, `key_file`,
        `token_file`, `secret_file`, `access_token_file` and the secret files of task
        actions become systemd credentials of the server.
```
Please replace `Gradient repository` with a link to the docs.
