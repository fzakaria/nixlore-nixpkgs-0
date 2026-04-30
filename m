From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Thu, 30 Apr 2026 02:13:49 +0000
Message-ID: <514568.rc3165271333@nixpkgs.nixlore.dev>
In-Reply-To: <514568.patch.5307ba3307a2@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.patch.5307ba3307a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3165271333
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-finance/default.nix b/pkgs/development/python-modules/qiskit-finance/default.nix
> @@ -80,7 +80,7 @@ buildPythonPackage rec {
>      description = "Software for developing quantum computing programs";
>      homepage = "https://qiskit.org";
>      downloadPage = "https://github.com/QISKit/qiskit-optimization/releases";
> -    changelog = "https://qiskit.org/documentation/release_notes.html";
> +    changelog = "https://quantum.cloud.ibm.com/docs/en/api/qiskit/release-notes";
>      license = lib.licenses.asl20;
>      maintainers = [ ];

This one need to be extracted bc `homepage` changed
