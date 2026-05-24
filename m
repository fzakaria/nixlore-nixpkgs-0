From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-pomodoro: 0.28.1 -> 1.1.1
Date: Sun, 24 May 2026 17:09:46 +0000
Message-ID: <521258.rc3295017491@nixpkgs.nixlore.dev>
In-Reply-To: <521258.patch.ada8e2e28039@nixpkgs.nixlore.dev>
References: <521258@nixpkgs.nixlore.dev> <521258.patch.ada8e2e28039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521258#discussion_r3295017491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-pomodoro/package.nix b/pkgs/by-name/gn/gnome-pomodoro/package.nix
> @@ -6,31 +6,33 @@
> [...]
> +  version = "1.1.1";
>  
>    src = fetchFromGitHub {
> -    owner = "gnome-pomodoro";
> -    repo = "gnome-pomodoro";
> +    owner = "focustimerhq";
> +    repo = "FocusTimer";
>      rev = version;

```suggestion
    tag = version;
```
