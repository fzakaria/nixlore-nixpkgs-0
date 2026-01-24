From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firewarden: init at 1.1.5
Date: Sat, 24 Jan 2026 19:12:44 +0000
Message-ID: <483386.rc2724510050@nixpkgs.nixlore.dev>
In-Reply-To: <483386.patch.355a3580f7bd@nixpkgs.nixlore.dev>
References: <483386@nixpkgs.nixlore.dev> <483386.patch.355a3580f7bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483386#discussion_r2724510050
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewarden/package.nix b/pkgs/by-name/fi/firewarden/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      sandboxing, creating isolated environments with temporary filesystems.
> +      It is particularly useful for mitigating harm caused by opening potentially
> +      malicious files, such as PDFs and images.
> +    '';
> +    homepage = "https://github.com/pigmonkey/firewarden";
> +    license = licenses.unlicense;
> +    maintainers = [ lib.maintainers.brett ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "Open a program within a private Firejail sandbox";
    longDescription = ''
      Firewarden is a bash script that wraps application launches with Firejail
      sandboxing, creating isolated environments with temporary filesystems.
      It is particularly useful for mitigating harm caused by opening potentially
      malicious files, such as PDFs and images.
    '';
    homepage = "https://github.com/pigmonkey/firewarden";
    license = lib.licenses.unlicense;
    maintainers = [ lib.maintainers.brett ];
    platforms = lib.platforms.linux;
```
