From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy/Procedure for additions to knownVulnerabilities with dependents
Date: Sun, 31 Aug 2025 07:39:48 +0000
Message-ID: <438361.c3239862261@nixpkgs.nixlore.dev>
In-Reply-To: <438361@nixpkgs.nixlore.dev>
References: <438361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438361#issuecomment-3239862261
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be a policy when a package is unmaintained to add a `knownVulenability` that it's unmaintained like:

```nix
meta = {
knownVulnerabilities = [ "unmaintained" ];
maintainers = with lib.maintainers; [ ];
.....
}
```

I will look into implementing a draft policy for this and usage of knownVulnerabilities.
