From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: update the vulnerability tracking section with the security tracker
Date: Tue, 28 Jul 2026 09:04:24 +0000
Message-ID: <544704.rc3664206921@nixpkgs.nixlore.dev>
In-Reply-To: <544704.patch.a52deb5e3c2c@nixpkgs.nixlore.dev>
References: <544704@nixpkgs.nixlore.dev> <544704.patch.a52deb5e3c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544704#discussion_r3664206921
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1219,47 +1219,28 @@ Security fixes are submitted in the same way as other changes and thus the same
> [...]
> +### Vulnerability tracker
>  
> -#### Issues
> +Vulnerable packages in Nixpkgs are tracked using the [Nixpkgs security tracker](https://tracker.security.nixos.org/).
>  
> -Vulnerable packages in Nixpkgs are managed using issues.
> -Currently opened ones can be found using the following:
> +CVEs are automatically matched against Nixpkgs derivations and reviewed by the security team.

```suggestion
CVEs are automatically matched against Nixpkgs derivations and reviewed by the [security team](https://nixos.org/community/teams/security/).
```
So uninitiated readers have something to hold on to.
