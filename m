From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloodhound-ce-python: init at 1.8.0
Date: Thu, 25 Sep 2025 05:40:20 +0000
Message-ID: <445823.rc2377794202@nixpkgs.nixlore.dev>
In-Reply-To: <445823.patch.eff98bfcd1d1@nixpkgs.nixlore.dev>
References: <445823@nixpkgs.nixlore.dev> <445823.patch.eff98bfcd1d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445823#discussion_r2377794202
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bloodhound-ce-py/default.nix b/pkgs/development/python-modules/bloodhound-ce-py/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python based ingestor for BloodHound (Community Edition), based on Impacket";
> +    mainProgram = "bloodhound-ce-python";
> +    homepage = "https://github.com/dirkjanm/BloodHound.py";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ marv963 ];
> +  };

```suggestion
  meta = {
    description = "Python based ingestor for BloodHound (Community Edition), based on Impacket";
    mainProgram = "bloodhound-ce-python";
    homepage = "https://github.com/dirkjanm/BloodHound.py";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ marv963 ];
  };
```
