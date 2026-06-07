From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seqhasher: init at 1.2.0
Date: Sun, 07 Jun 2026 19:09:58 +0000
Message-ID: <529114.rc3369926257@nixpkgs.nixlore.dev>
In-Reply-To: <529114.patch.f9f8b12f9170@nixpkgs.nixlore.dev>
References: <529114@nixpkgs.nixlore.dev> <529114.patch.f9f8b12f9170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529114#discussion_r3369926257
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seqhasher/package.nix b/pkgs/by-name/se/seqhasher/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A tool for hashing individual sequences in FASTA/FASTQ files";

```suggestion
    description = "Tool for hashing individual sequences in FASTA/FASTQ files";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
