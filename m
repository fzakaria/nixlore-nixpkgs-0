From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.5.10 -> 2.6.6
Date: Wed, 22 Oct 2025 12:23:57 +0000
Message-ID: <454349.c3432100975@nixpkgs.nixlore.dev>
In-Reply-To: <454349@nixpkgs.nixlore.dev>
References: <454349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454349#issuecomment-3432100975
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we move directly to 2.6.3?

```nix
  pname = "teams-for-linux";
  version = "2.6.3";

  src = fetchFromGitHub {
    owner = "IsmaelMartinez";
    repo = "teams-for-linux";
    tag = "v${version}";
    hash = "sha256-iUa7moayjP29qCr0IQLKaftbtbErrPX+po1etkRLpow=";
  };

  npmDepsHash = "sha256-G/RZej9cC8roADiQDkpnBT8fs+K4CxXdTG/SRV3b5dc=";
```
