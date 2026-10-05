From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oclgrind: init at 26.03.1
Date: Mon, 05 Oct 2026 20:50:31 +0000
Message-ID: <502477.rc4188651426@nixpkgs.nixlore.dev>
In-Reply-To: <502477.patch.ee43d802e86d@nixpkgs.nixlore.dev>
References: <502477@nixpkgs.nixlore.dev> <502477.patch.ee43d802e86d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502477#discussion_r4188651426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/oclgrind/package.nix b/pkgs/by-name/oc/oclgrind/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "OpenCL device simulator and debugger";
> +    homepage = "https://github.com/jrprice/oclgrind";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ athas ];

```suggestion
  meta = {
    description = "OpenCL device simulator and debugger";
    homepage = "https://github.com/jrprice/oclgrind";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ athas ];
```
