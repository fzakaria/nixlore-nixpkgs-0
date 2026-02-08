From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abfahrt: init at 0.2.0
Date: Sun, 08 Feb 2026 22:41:25 +0000
Message-ID: <485881.rc2779983686@nixpkgs.nixlore.dev>
In-Reply-To: <485881.patch.98d6b26e00c2@nixpkgs.nixlore.dev>
References: <485881@nixpkgs.nixlore.dev> <485881.patch.98d6b26e00c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485881#discussion_r2779983686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abfahrt/package.nix b/pkgs/by-name/ab/abfahrt/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ldflags = [
> +    "-X 'main.version=${version}'"
> +  ];
> +
> +  env.CGO_ENABLED = 0;
> +
> +  meta = {
> +    description = "A simple command line timetable for swiss public transport";

```suggestion
    description = "Simple command line timetable for swiss public transport";
```
