From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Sat, 20 Sep 2025 13:56:38 +0000
Message-ID: <444597.c3314986571@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3314986571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, does not look like a duplicate after all, but I'm not sure why `config.cudaSupport` is missing for you.
```
nix-repl> :l <nixpkgs>
confAdded 25817 variables.

nix-repl> config
{
  allowAliases = true;
  allowBroken = false;
  allowUnfree = true;
  allowUnsupportedSystem = false;
  allowVariants = true;
  checkMeta = false;
  configurePlatformsByDefault = false;
  contentAddressedByDefault = false;
  cudaSupport = false;
  doCheckByDefault = false;
  enableParallelBuildingByDefault = false;
  fetchedSourceNameDefault = "source";
  microsoftVisualStudioLicenseAccepted = false;
  replaceBootstrapFiles = { ... };
  rewriteURL = { ... };
  rocmSupport = false;
  showDerivationWarnings = [ ];
  strictDepsByDefault = false;
  structuredAttrsByDefault = false;
  warnUndeclaredOptions = false;
  warnings = [ ];
}
```
