From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysklogd: 1.5.1 -> 2.7.2, replace with maintained fork
Date: Fri, 10 Oct 2025 18:39:51 +0000
Message-ID: <450725.rc2421664245@nixpkgs.nixlore.dev>
In-Reply-To: <450725.patch.dbac1d547068@nixpkgs.nixlore.dev>
References: <450725@nixpkgs.nixlore.dev> <450725.patch.dbac1d547068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450725#discussion_r2421664245
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysklogd/package.nix b/pkgs/by-name/sy/sysklogd/package.nix
> @@ -1,52 +1,37 @@
> [...]
> -
> -  meta = with lib; {
> -    description = "System logging daemon";
> -    platforms = platforms.linux;
> -    license = licenses.gpl2Plus;
> +  meta = {
> +    description = "BSD syslog daemon with syslog()/syslogp() API replacement for Linux, RFC3164 + RFC5424";
> +    homepage = "https://troglobit.com/projects/sysklogd/";

returns 404

use either https://troglobit.com/sysklogd.html (linked in the repo) or the repo link itself
