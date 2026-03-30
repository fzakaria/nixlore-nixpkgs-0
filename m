From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-ep: init at 1.2.1
Date: Mon, 30 Mar 2026 16:24:27 +0000
Message-ID: <505029.c4156356228@nixpkgs.nixlore.dev>
In-Reply-To: <505029@nixpkgs.nixlore.dev>
References: <505029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505029#issuecomment-4156356228
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gaetan in 🌐 build02 in nixpkgs on  deepep [$] took 3s
❯ nix-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python3Packages.deep-ep.override { cudaCapabilities = [ "9.0" "9.0a" "10.0" ]; }'
/nix/store/p4k1m65ag0c8v9bdhshc7alfph9dg89g-python3.13-deep-ep-1.2.1

gaetan in 🌐 build02 in nixpkgs on  deepep [$]
❯ nix-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python3Packages.deep-ep.override { cudaCapabilities = [ "8.0" "8.6" "8.9" "9.0" "9.0a" "10.0" ]; }'
evaluation warning: python3Packages.deepep: Disabling SM90 features as the provided `cudaCapabilities` list include '8.0'
/nix/store/8fhsmk21n1y6xsmrk0b1afnphb2hpydn-python3.13-deep-ep-1.2.1
```
