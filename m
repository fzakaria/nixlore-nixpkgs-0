From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.thewatchman: init at 0.7.0-beta.1
Date: Tue, 09 Dec 2025 00:44:49 +0000
Message-ID: <469133.rc2600646566@nixpkgs.nixlore.dev>
In-Reply-To: <469133.patch.df21a867c746@nixpkgs.nixlore.dev>
References: <469133@nixpkgs.nixlore.dev> <469133.patch.df21a867c746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469133#discussion_r2600646566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace custom_components/watchman/manifest.json \
> +      --replace-fail "prettytable==3.12.0" "prettytable"
> +  '';
> +
> +  dontBuild = true;
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
