From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysklogd: 1.5.1 -> 2.7.2, replace with maintained fork
Date: Fri, 10 Oct 2025 18:42:23 +0000
Message-ID: <450725.rc2421674645@nixpkgs.nixlore.dev>
In-Reply-To: <450725.rc2421664245@nixpkgs.nixlore.dev>
References: <450725@nixpkgs.nixlore.dev> <450725.rc2421664245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450725#discussion_r2421674645
X-GitHub-Login: aanderse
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

ah thanks! i wrote this expression some time ago and the web page has been updated since then... will fix up tonight
