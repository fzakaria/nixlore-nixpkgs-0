From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntlm_theft: init at 0-unstable-2026-09-09
Date: Fri, 15 May 2026 22:09:28 +0000
Message-ID: <506133.rc3251255914@nixpkgs.nixlore.dev>
In-Reply-To: <506133.r4301679751@nixpkgs.nixlore.dev>
References: <506133@nixpkgs.nixlore.dev> <506133.r4301679751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506133#discussion_r3251255914
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntlm-theft/package.nix b/pkgs/by-name/nt/ntlm-theft/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Greenwolf";
> +    repo = "ntlm_theft";
> +    rev = "9750e537444a411e99555155b3a32fad745ae3d4";
> +    hash = "sha256-wahjAokAbOa9gpiLO77ZgMaqWCOH34oJBrbEqgoxz8E=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3Packages; [
```
