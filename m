From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: init at 1.0.1
Date: Tue, 06 Jan 2026 16:12:41 +0000
Message-ID: <477282.rc2665460024@nixpkgs.nixlore.dev>
In-Reply-To: <477282.patch.30794b05b1b1@nixpkgs.nixlore.dev>
References: <477282@nixpkgs.nixlore.dev> <477282.patch.30794b05b1b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477282#discussion_r2665460024
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      "-lXdmcp"
> +    ]
> +  );
> +
> +  meta = {
> +    description = "Ursa Major Stargate 323 reverb plugin";
> +    homepage = "https://github.com/tiagolr/SG-323";
> +    changelog = "https://github.com/tiagolr/SG-323/releases/tag/v${finalAttrs.version}";

```suggestion
    homepage = "https://github.com/greyboxaudio/SG-323";
    changelog = "https://github.com/greyboxaudio/SG-323/releases/tag/v${finalAttrs.version}";
```
To mirror `src`.
