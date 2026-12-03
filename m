From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 16:55:28 +0000
Message-ID: <569488.rc4788229250@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4788229250
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +
> +The consumer reads the resource from `response`.
> +In the example, the path of the secret file is `cfg.passwordSecret.response.path`.
> +
> +A consumer can keep an option without a contract next to the contract option.
> +For example, `services.stash.passwordFile` takes a plain path.
> +If the user sets `services.stash.passwordSecret`, the module sets `passwordFile` to `cfg.passwordSecret.response.path` with `lib.mkDefault`.
> +A consumer can also accept a value with or without a contract in one option, with `types.oneOf [ types.path contractType ]`.

I can't really follow this. Is this a different use case? Why do we show it here if we didn't finish the basic one?

At least for me, the inline code makes it extremely hard to visualise what the final thing will be like. If this is a separate thing, show it as a dedicated code block. This gets harder as these pieces become new snippets to insert into an existing arrangement, but that's really the only ergonomic (read: human-readable) way of presenting it, short of making a video.
