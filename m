From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avm: init at 1.0.0
Date: Mon, 01 Jun 2026 10:10:43 +0000
Message-ID: <526548.rc3333304315@nixpkgs.nixlore.dev>
In-Reply-To: <526548.patch.aaad7f797d95@nixpkgs.nixlore.dev>
References: <526548@nixpkgs.nixlore.dev> <526548.patch.aaad7f797d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526548#discussion_r3333304315
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avm/package.nix b/pkgs/by-name/av/avm/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/AOMediaCodec/avm";
> +    description = "AVM (AOM Video Model) is the reference software for AV2 codec from Alliance for Open Media";
> +    changelog = "https://github.com/AOMediaCodec/avm/blob/v${finalAttrs.version}/CHANGELOG";

```suggestion
    changelog = "https://github.com/AOMediaCodec/avm/blob/${finalAttrs.src.tag}/CHANGELOG";
```
Smalll nitpick (only appliable if you changed rev by tag before)
