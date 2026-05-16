From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmwareTools: include dtc and gcc in nativeBuildInputs to fix darwin build
Date: Sat, 16 May 2026 18:53:59 +0000
Message-ID: <521015.r4304104769@nixpkgs.nixlore.dev>
In-Reply-To: <521015@nixpkgs.nixlore.dev>
References: <521015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521015#pullrequestreview-4304104769
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521015`
Commit: `538fb9d3df98c4514e3562cda5b49e0b9c83623e`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- armTrustedFirmwareTools
```
[nix-shell:~/.cache/nixpkgs-review/pr-521015]$ ./results/armTrustedFirmwareTools-aarch64-darwin/bin/fiptool help
usage: fiptool [--verbose] <command> [<args>]
Global options supported:
  --verbose	Enable verbose output for all commands.

Commands supported:
  info		List images contained in FIP.
  create	Create a new FIP with the given images.
  update	Update an existing FIP with the given images.
  unpack	Unpack images from FIP.
  remove	Remove images from FIP.
  version	Show fiptool version.
  help		Show help for given command.

[nix-shell:~/.cache/nixpkgs-review/pr-521015]$ ./results/armTrustedFirmwareTools-aarch64-darwin/bin/cert_create -h
NOTICE:  CoT Generation Tool: Built : 00:00:00, Jan  1 1980
NOTICE:  Target platform: TBBR -DGeneric


The certificate generation tool loads the binary images and
optionally the RSA or ECC keys, and outputs the key and content
certificates properly signed to implement the chain of trust.
If keys are provided, they must be in PEM format.
Certificates are generated in DER format.

Usage:
	./results/armTrustedFirmwareTools-aarch64-darwin/bin/cert_create [OPTIONS]

Available options:
	-h,--help                        Print this message and exit
	-a,--key-alg <arg>               Key algorithm: 'rsa' (default)- RSAPSS scheme as per PKCS#1 v2.1, 'ecdsa', 'ecdsa-brainpool-regular', 'ecdsa-brainpool-twisted'
	-b,--key-size <arg>              Key size (for supported algorithms).
[..]
```

Reviewed-by: gefla <gefla@users.noreply.github.com>
