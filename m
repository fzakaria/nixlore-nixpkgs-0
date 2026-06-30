From: "snifexx" <snifexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Tue, 30 Jun 2026 12:47:24 +0000
Message-ID: <536666.rc3498807835@nixpkgs.nixlore.dev>
In-Reply-To: <536666.rc3494650805@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.rc3494650805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3498807835
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haretoolshook/hare-tools-hook.sh b/pkgs/by-name/ha/haretoolshook/hare-tools-hook.sh
> @@ -0,0 +1,8 @@
> +addHareToolpath() {
> +  local -r toolpath="${1-}/libexec/hare"

It is standard hare tool workflow. From manpage:
Third-party  tools  are  installed  in the "libexec" directory that the toolchain was
       configured with, which is typically /usr/libexec/hare. Each is prefixed with "hare-",
       so on a typical configuration, hare tool example will run  /usr/libexec/hare/hare-ex‐
       ample.
