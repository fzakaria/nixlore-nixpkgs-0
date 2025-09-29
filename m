From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bloodhound-ce: init at 1.8.0
Date: Mon, 29 Sep 2025 01:36:38 +0000
Message-ID: <446861.rc2386498278@nixpkgs.nixlore.dev>
In-Reply-To: <446861.patch.1aea88a2a33b@nixpkgs.nixlore.dev>
References: <446861@nixpkgs.nixlore.dev> <446861.patch.1aea88a2a33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446861#discussion_r2386498278
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce-python/package.nix b/pkgs/by-name/bl/bloodhound-ce-python/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pythonImportsCheck = [ "bloodhound" ];
> +
> +  meta = with lib; {
> +    description = "Python based ingestor for BloodHound (Community Edition), based on Impacket";
> +    mainProgram = "bloodhound-ce-python";
> +    homepage = "https://github.com/dirkjanm/BloodHound.py/tree/bloodhound-ce";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ marv963 ];

```suggestion
    maintainers = with lib.maintainers; [ marv963 ];
```
