From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdev: init at 3.8.1
Date: Fri, 06 Mar 2026 05:54:11 +0000
Message-ID: <491088.rc2893986495@nixpkgs.nixlore.dev>
In-Reply-To: <491088.rc2893219341@nixpkgs.nixlore.dev>
References: <491088@nixpkgs.nixlore.dev> <491088.rc2893219341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r2893986495
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  meta = {
> +    mainProgram = "webdev";
> +    homepage = "https://dart.dev/tools/webdev";
> +    description = "A command-line tool for developing and deploying web applications with Dart.";

This was taken directly from the upstream. Should we change it or do the users expect the same?
I agree with removing the `.` because that's the policy.
https://github.com/dart-lang/webdev/blob/5771ee58119af9835a3005a86fae4556c69d97f0/webdev/README.md?plain=1#L1
