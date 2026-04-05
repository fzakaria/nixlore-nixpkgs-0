From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 8.4.1
Date: Sun, 05 Apr 2026 04:16:45 +0000
Message-ID: <468937.rc3036381536@nixpkgs.nixlore.dev>
In-Reply-To: <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
References: <468937@nixpkgs.nixlore.dev> <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468937#discussion_r3036381536
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -17,13 +18,13 @@ let
> [...]
> +  version = "8.4.1";
>  
>    src = fetchFromGitHub {
>      owner = "SpecterOps";
>      repo = "BloodHound";
>      tag = "v${version}";
> -    hash = "sha256-mIoQkxUxv2BktFGSLKo5RVEF/7JByiyCWC2o9GWS9w4=";
> +    hash = "sha256-TEmt12ELVIj0RgKkw0VRYaLX5okOv3EvLLB1cWJmXFw=";

```suggestion
    hash = "sha256-6mcMBjsusYWQewhoDbJLcC2FQ1+bqJCvJyf5FBOv1tc=";
```
