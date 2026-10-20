From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autograder: init at 0-unstable-2026-10-27
Date: Tue, 20 Oct 2026 18:00:17 +0000
Message-ID: <429520.rc4328410809@nixpkgs.nixlore.dev>
In-Reply-To: <429520.patch.cfe7416206ab@nixpkgs.nixlore.dev>
References: <429520@nixpkgs.nixlore.dev> <429520.patch.cfe7416206ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429520#discussion_r4328410809
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autograder/package.nix b/pkgs/by-name/au/autograder/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = {
> +    description = "Clone and build repos from Github Classroom";
> +    longDescription = ''
> +      `grade` is a tool for Computer Science students and instructors
> +      to test student projects for correctness.
> +    '';
> +    homepage = "https://github.com/phpeterson-usf/autograder";

```suggestion
    homepage = "https://github.com/usfca-cs-tools/autograder";
```
