From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seqhasher: init at 1.2.0
Date: Sun, 07 Jun 2026 19:09:02 +0000
Message-ID: <529114.rc3369924983@nixpkgs.nixlore.dev>
In-Reply-To: <529114.patch.f9f8b12f9170@nixpkgs.nixlore.dev>
References: <529114@nixpkgs.nixlore.dev> <529114.patch.f9f8b12f9170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529114#discussion_r3369924983
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seqhasher/package.nix b/pkgs/by-name/se/seqhasher/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A tool for hashing individual sequences in FASTA/FASTQ files";
> +    homepage = "https://github.com/vmikk/seqhasher";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/vmikk/seqhasher/blob/236b542be5600d1606fcdc2e8666be2ca64969c1/seqhasher.go#L2
