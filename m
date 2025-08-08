From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeyfetch: init at 1.5.0
Date: Fri, 08 Aug 2025 18:02:36 +0000
Message-ID: <430924.rc2263700940@nixpkgs.nixlore.dev>
In-Reply-To: <430924.patch.3b24ca134a58@nixpkgs.nixlore.dev>
References: <430924@nixpkgs.nixlore.dev> <430924.patch.3b24ca134a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430924#discussion_r2263700940
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/honeyfetch/package.nix b/pkgs/by-name/ho/honeyfetch/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "honeyfetch";
> +  version = "1.5.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "ahoneybun";
> +    repo = "honeyfetch";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-lFp7L3tcqZ1jAL7V7tfUJDPKO2WCvMekUx+p12fNlcM=";

```suggestion
    hash = "sha256-lFp7L3tcqZ1jAL7V7tfUJDPKO2WCvMekUx+p12fNlcM=";
```
for sri hash use hash
