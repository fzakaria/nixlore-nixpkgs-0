From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfel-llm: init at 1.0.5
Date: Mon, 20 Apr 2026 16:18:26 +0000
Message-ID: <508084.rc3112100160@nixpkgs.nixlore.dev>
In-Reply-To: <508084.patch.efb2bfafc54f@nixpkgs.nixlore.dev>
References: <508084@nixpkgs.nixlore.dev> <508084.patch.efb2bfafc54f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508084#discussion_r3112100160
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apfel-llm/package.nix b/pkgs/by-name/ap/apfel-llm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Local Apple Intelligence LLM CLI and server";
> +    homepage = "https://github.com/Arthur-Ficial/apfel";
> +    license = lib.licenses.mit;
> +    platforms = [ "aarch64-darwin" ];
> +    mainProgram = "apfel";

```suggestion
    mainProgram = "apfel";
    sourceProvenance = [
      lib.sourceTypes.binaryNativeCode
    ];
```
