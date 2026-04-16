From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar: init at 0.2.9
Date: Thu, 16 Apr 2026 22:44:04 +0000
Message-ID: <501774.rc3096804530@nixpkgs.nixlore.dev>
In-Reply-To: <501774.patch.3742450c091f@nixpkgs.nixlore.dev>
References: <501774@nixpkgs.nixlore.dev> <501774.patch.3742450c091f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501774#discussion_r3096804530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar/package.nix b/pkgs/by-name/so/sonar/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "RasKrebs";
> +    repo = "sonar";
> +    tag = "v${version}";
> +    hash = "sha256-rEAc0lmpxxnaS1kwyPPW6LE4XxjAItIV/vjYTRm+Cvw=";
> +  };
> +
> +  vendorHash = "sha256-komX1AmHt2NoF1x6xsNa2RFkfVzOXfYEMPhT0zwMxjw=";

```suggestion
  pname = "sonar";
  version = "0.2.9";

  src = fetchFromGitHub {
    owner = "RasKrebs";
    repo = "sonar";
    tag = "v${version}";
    hash = "sha256-rEAc0lmpxxnaS1kwyPPW6LE4XxjAItIV/vjYTRm+Cvw=";
  };

  vendorHash = "sha256-komX1AmHt2NoF1x6xsNa2RFkfVzOXfYEMPhT0zwMxjw=";

  __structuredAttrs = true;

```

__structuredAttrs should go somewhere but probaby nlt before pname or version 😅
