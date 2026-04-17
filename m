From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Fri, 17 Apr 2026 07:18:59 +0000
Message-ID: <504200.rc3098528022@nixpkgs.nixlore.dev>
In-Reply-To: <504200.rc3096836649@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.rc3096836649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3098528022
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -0,0 +1,377 @@
> [...]
> +      });
> +    };
> +
> +    assertions = [
> +      {
> +        assertion = cfg.jmap_server_url != null || cfg.allow_custom_jmap_endpoint == true;
> +        message = ''
> +          <option>services.bulwark.jmap_server_url</option> needs to be set when <option>services.bulwark.allow_custom_jmap_endpoint</option> is `false`.

You mean the `<option>` stuff?
