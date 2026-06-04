From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npq: init at 3.19.6
Date: Thu, 04 Jun 2026 06:55:04 +0000
Message-ID: <527855.rc3354083572@nixpkgs.nixlore.dev>
In-Reply-To: <527855.patch.9855777f8683@nixpkgs.nixlore.dev>
References: <527855@nixpkgs.nixlore.dev> <527855.patch.9855777f8683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527855#discussion_r3354083572
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npq/package.nix b/pkgs/by-name/np/npq/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  meta = with lib; {
> +    description = "Marshall your npm/npm package installs";
> +    homepage = "https://github.com/lirantal/npq";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.kynsonszetau ];
> +    mainProgram = "npq";

```suggestion
  meta = {
    description = "Marshall your npm/npm package installs";
    homepage = "https://github.com/lirantal/npq";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ kynsonszetau ];
    mainProgram = "npq";
```
Cleaner this way
