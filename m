From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Tue, 16 Dec 2025 08:05:45 +0000
Message-ID: <470163.rc2622224498@nixpkgs.nixlore.dev>
In-Reply-To: <470163.patch.867433dc45aa@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev> <470163.patch.867433dc45aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#discussion_r2622224498
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdk-ciel/package.nix b/pkgs/by-name/pd/pdk-ciel/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fossi-foundation";
> +    repo = "ciel";
> +    tag = version;
> +    hash = "sha256-/B4s0X+/2rTkR81zK5fwFKmMAgfFYH2n/6etH7WYyik=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
