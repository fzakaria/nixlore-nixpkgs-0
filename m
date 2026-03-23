From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixedit: init at 0.1.0
Date: Mon, 23 Mar 2026 07:04:18 +0000
Message-ID: <501736.rc2973237196@nixpkgs.nixlore.dev>
In-Reply-To: <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
References: <501736@nixpkgs.nixlore.dev> <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501736#discussion_r2973237196
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "nixedit";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "roamingparrot";
> +    repo = "nixos-config-manager";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-045d4f72c0f58978cbadb7e2a1aece2246ff6213772065a71f394793ed6949c7";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-JEDT8uI+UqaEwYhrpT0O7foxErivzklbQfnQcg0Ok/s=";
```
