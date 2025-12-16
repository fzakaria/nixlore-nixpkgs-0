From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasasa: init at 1.1.4
Date: Tue, 16 Dec 2025 07:45:15 +0000
Message-ID: <471016.rc2622165677@nixpkgs.nixlore.dev>
In-Reply-To: <471016.patch.358e55dca109@nixpkgs.nixlore.dev>
References: <471016@nixpkgs.nixlore.dev> <471016.patch.358e55dca109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471016#discussion_r2622165677
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasasa/package.nix b/pkgs/by-name/ka/kasasa/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    longDescription = ''
> +      Clip and pin what's important to a small floating window, so you don't
> +      have to switch between windows or workspaces repeatedly. The window can
> +      become miniaturized or have its opacity reduced, in order to not block
> +      what's behind it.
> +    '';
> +    homepage = "https://github.com/KelvinNovais/Kasasa";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```

https://github.com/search?q=repo%3AKelvinNovais%2FKasasa%20gpl-3.0&type=code
