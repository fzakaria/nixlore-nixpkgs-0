From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 04:17:56 +0000
Message-ID: <534826.rc3479103707@nixpkgs.nixlore.dev>
In-Reply-To: <534826.rc3478787982@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev> <534826.rc3478787982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#discussion_r3479103707
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +        --add-opens=javafx.controls/javafx.scene.control.skin=ALL-UNNAMED \
> +        -classpath @out@/lib/app/desktop.jar:@out@/lib/app/* \
> +        ${args} bisq.desktop.app.BisqAppMain "$@"
> +    '';
> +
> +  # A release is signed by one of the Bisq signing keys (see signingkey.asc in
> +  # the release, which for 1.10.2 is E222AA02). All three are imported so the
> +  # package keeps verifying future releases signed by any of them.

Reduced this comment.
