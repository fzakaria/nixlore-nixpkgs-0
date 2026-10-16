From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Fri, 16 Oct 2026 21:35:06 +0000
Message-ID: <574536.rc4299570484@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4299570484
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/command-not-found.pl b/pkgs/by-name/co/command-not-found/command-not-found.pl
> @@ -6,10 +6,13 @@
>  use String::ShellQuote;
>  use Config;
> 
> +if ($#ARGV + 1 < 1) {


```suggestion
if (@ARGV < 1) {
```
Absolute Perl beginner here, but this seems simpler.
