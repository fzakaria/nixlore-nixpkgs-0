From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Sun, 19 Jul 2026 12:31:16 +0000
Message-ID: <483119.rc3610551309@nixpkgs.nixlore.dev>
In-Reply-To: <483119.patch.dff6df4a8e03@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev> <483119.patch.dff6df4a8e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#discussion_r3610551309
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcj4540dw/package.nix b/pkgs/by-name/mf/mfcj4540dw/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  meta = {
> +    description = "Brother MFC-J4540DW driver";
> +    downloadPage = "https://www.brother.com.au/en/support/mfc-j4540dw/downloads";
> +    homepage = "http://www.brother.com/";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = with lib.licenses; unfree;
> +    maintainers = with lib.maintainers; [ TwoUnderscorez ];

Shorter & simpler:


```suggestion
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    license = lib.licenses.unfree;
    maintainers = [ lib.maintainers.TwoUnderscorez ];
```
