From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Fri, 12 Dec 2025 16:45:13 +0000
Message-ID: <470163.rc2614908745@nixpkgs.nixlore.dev>
In-Reply-To: <470163.r3572715130@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev> <470163.r3572715130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#discussion_r2614908745
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/python-ciel/package.nix b/pkgs/by-name/py/python-ciel/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A tool for managing Process Design Kits (PDKs) for ASIC and FPGA flows.";
> +    homepage = "https://github.com/fossi-foundation/ciel";
> +    license = licenses.asl20;
> +    maintainers = [ gonsolo ];
> +  };

```suggestion
  meta = {
    description = "A tool for managing Process Design Kits (PDKs) for ASIC and FPGA flows.";
    homepage = "https://github.com/fossi-foundation/ciel";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ gonsolo ];
  };
```
