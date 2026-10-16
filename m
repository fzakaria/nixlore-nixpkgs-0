From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Fri, 16 Oct 2026 21:11:07 +0000
Message-ID: <485667.rc4299381610@nixpkgs.nixlore.dev>
In-Reply-To: <485667.patch.b7ecb2872c34@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev> <485667.patch.b7ecb2872c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#discussion_r4299381610
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1899,6 +1899,18 @@
> [...]
> +    name = "Andrew Voynov";
> +    github = "Andrew15-5";
> +    githubId = 37143421;
> +    email = "andrewvoynov.b@gmail.com";
> +    matrix = "@andrew15_5:matrix.org";
> +    keys = [
> +      {
> +        fingerprint = "CB7B 1F73 C2AC 56C4 D4D2  D690 1BE9 2DD6 8570 0329";

What keyserver? I'm not able to `gpg --recv-keys` your key and [I need to verify](https://github.com/NixOS/nixpkgs/tree/97f0ebe348f6d1842d865033963e2ecd7927962b/maintainers#individual-maintainer-list) that your commits are signed with this key.

(Alternatively, you could also remove your `keys`.)
