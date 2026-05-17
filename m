From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Sun, 17 May 2026 19:19:12 +0000
Message-ID: <503858.rc3255340119@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3255340119
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/secrets.section.md b/doc/functions/secrets.section.md
> @@ -0,0 +1,237 @@
> [...]
> +```
> +
> +The function then returns a bash script whose purpose is to replace all those placeholders
> +with the secret coming from the path in the `_secret` attr.
> +Usually this bash script is placed inside the `serviceConfig.ExecStartPre` of the systemd service
> +needing the configuration file. See the next sections for examples.
> +
> +Assuming the file `/run/secrets/path/to/secret` exists on the target host and contains

```suggestion
Assuming the file `/run/secrets/path/to/secret` is readable on the target host and contains
```
