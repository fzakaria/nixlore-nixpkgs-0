From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.22.0 -> 0.23.0
Date: Mon, 25 Aug 2025 00:27:04 +0000
Message-ID: <435576.rc2296873406@nixpkgs.nixlore.dev>
In-Reply-To: <435576.patch.8ffe606188d6@nixpkgs.nixlore.dev>
References: <435576@nixpkgs.nixlore.dev> <435576.patch.8ffe606188d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435576#discussion_r2296873406
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -7,70 +7,68 @@
> [...]
> -    "--skip=includes_base_instructions_override_in_request"
> -    "--skip=includes_user_instructions_message_in_request"
> -    "--skip=originator_config_override_is_used"
> -    "--skip=prefixes_context_and_instructions_once_and_consistently_across_requests"
> -    # Fails with 'called `Result::unwrap()` on an `Err` value: NotPresent'
> -    "--skip=azure_overrides_assign_properties_used_for_responses_url"
> -    "--skip=env_var_overrides_loaded_auth"
> +    # Needs access to python3. However, adding python3 to nativeCHeckInputs doesn't resolve the issue

```suggestion
    # Needs access to python3. However, adding python3 to nativeCheckInputs doesn't resolve the issue
```
