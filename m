From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfait: init at 0.4.9
Date: Sun, 15 Feb 2026 03:19:09 +0000
Message-ID: <490556.rc2808440715@nixpkgs.nixlore.dev>
In-Reply-To: <490556.patch.4e052beb3718@nixpkgs.nixlore.dev>
References: <490556@nixpkgs.nixlore.dev> <490556.patch.4e052beb3718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490556#discussion_r2808440715
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A powerful, fast and elegant task manager (CalDAV and local, GUI, TUI, and Android clients)";
> +    homepage = "https://codeberg.org/trougnouf/cfait";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ ];

`maintainers = [ ];` is a no-op and adds noise. Prefer omitting the `maintainers` attribute entirely when there are no maintainers to list.
```suggestion

```
