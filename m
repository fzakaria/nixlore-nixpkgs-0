From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Sat, 02 May 2026 05:42:48 +0000
Message-ID: <483119.rc3176208743@nixpkgs.nixlore.dev>
In-Reply-To: <483119.rc3021079085@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev> <483119.rc3021079085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#discussion_r3176208743
X-GitHub-Login: TwoUnderscorez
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
> +    maintainers = [ ];

@mweinelt Sorry to ping you, but it's been a month. Could you re-review my changes and let me know if there are any other problems?
