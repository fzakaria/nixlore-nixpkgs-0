From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 18:36:10 +0000
Message-ID: <471901.rc2632199548@nixpkgs.nixlore.dev>
In-Reply-To: <471901.patch.52fbdf3dee5c@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.patch.52fbdf3dee5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632199548
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
> @@ -18,12 +16,29 @@ let
>  in
>  
>  {
> -
> -  # Run the PatchELF derivation in a VM.
> +  # Run the PatchELF derivation in a VM and

```suggestion
```

the code comment looks to have been truncated but the original comment was just restating the function name "buildPatchelfInVM" so unless there was more you wanted to say there maybe just delete it
