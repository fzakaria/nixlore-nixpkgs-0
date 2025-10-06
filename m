From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ntrviewer-hr: init at 0.3.5.6
Date: Mon, 06 Oct 2025 19:07:07 +0000
Message-ID: <440787.rc2408045405@nixpkgs.nixlore.dev>
In-Reply-To: <440787.patch.0926bfc5f45a@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev> <440787.patch.0926bfc5f45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787#discussion_r2408045405
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1092,6 +1092,17 @@
> [...]
> +    github = "alejoheu";
> +    githubId = 144659394;
> +    name = "Alexander Johansen";
> +    keys = [
> +      {
> +        fingerprint = "602C 67BD 90DE 3A4A 2318 75AD BF7F 4F95 FE2D 3F0B";
> +      }
> +    ];

```suggestion
    keys = [ { fingerprint = "602C 67BD 90DE 3A4A 2318  75AD BF7F 4F95 FE2D 3F0B"; } ];
```

I'd collapse it for conciseness, there's also a missing space after the first 5 groups.
