From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototext: init at 0.3.0
Date: Sun, 11 Oct 2026 13:59:52 +0000
Message-ID: <572580.rc4241842705@nixpkgs.nixlore.dev>
In-Reply-To: <572580.rc4241767498@nixpkgs.nixlore.dev>
References: <572580@nixpkgs.nixlore.dev> <572580.rc4241767498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572580#discussion_r4241842705
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototext/package.nix b/pkgs/by-name/pr/prototext/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      it back, byte for byte, with or without the message's schema. Given a
> +      schema database it infers the message type, and it reports every
> +      encoding anomaly it meets (non-canonical varints, unknown fields,
> +      wire-type mismatches) in the text, so that the round trip stays
> +      lossless.
> +    '';
> +    homepage = "https://github.com/douzebis/prototools";
> +    changelog = "https://github.com/douzebis/prototools/blob/v${finalAttrs.version}/CHANGELOG.md";

OK
