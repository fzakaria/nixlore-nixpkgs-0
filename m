From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlcplus: 4.13.1 -> 5.0.0
Date: Tue, 20 Jan 2026 16:13:40 +0000
Message-ID: <452142.rc2709066548@nixpkgs.nixlore.dev>
In-Reply-To: <452142.patch.54670c1df379@nixpkgs.nixlore.dev>
References: <452142@nixpkgs.nixlore.dev> <452142.patch.54670c1df379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452142#discussion_r2709066548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qlcplus/default.nix b/pkgs/applications/misc/qlcplus/default.nix
> @@ -19,13 +20,13 @@
> [...]
>    pname = "qlcplus";
> -  version = "4.13.1";
> +  version = "5.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "mcallegari";
>      repo = "qlcplus";
>      rev = "QLC+_${version}";

```suggestion
    tag = "QLC+_${version}";
```
