From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili-video-downloader: init at 0.2.1
Date: Thu, 23 Apr 2026 23:29:45 +0000
Message-ID: <508525.rc3134534672@nixpkgs.nixlore.dev>
In-Reply-To: <508525@nixpkgs.nixlore.dev>
References: <508525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508525#discussion_r3134534672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili-video-downloader/package.nix b/pkgs/by-name/bi/bilibili-video-downloader/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Gui tool for downloading Bilibili videos";
> +    homepage = "https://github.com/lanyeeee/bilibili-video-downloader";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [

```suggestion
  meta = {
    description = "Gui tool for downloading Bilibili videos";
    homepage = "https://github.com/lanyeeee/bilibili-video-downloader";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [
```
