From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.battery_notes: init at 3.3.0
Date: Mon, 09 Feb 2026 01:19:30 +0000
Message-ID: <488436.rc2780190559@nixpkgs.nixlore.dev>
In-Reply-To: <488436.patch.707b63d8513e@nixpkgs.nixlore.dev>
References: <488436@nixpkgs.nixlore.dev> <488436.patch.707b63d8513e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488436#discussion_r2780190559
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # has no tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Home Assistant integration to provide battery details of devices";
> +    homepage = "https://github.com/andrew-codechimp/HA-Battery-Notes";
> +    changelog = "https://github.com/andrew-codechimp/HA-Battery-Notes/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/andrew-codechimp/HA-Battery-Notes/releases/tag/${src.tag}";
```
