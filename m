From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.azure-cli: Wrapper script prevents discovery of declaratively installed extensions
Date: Thu, 23 Apr 2026 11:48:42 +0000
Message-ID: <512671.c4304107849@nixpkgs.nixlore.dev>
In-Reply-To: <512671@nixpkgs.nixlore.dev>
References: <512671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512671#issuecomment-4304107849
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check the documentation of the azure-cli package: https://search.nixos.org/packages?channel=unstable&include_modular_service_options=1&include_nixos_options=1&query=azure-cli&show=azure-cli

You need to create a version of azure-cli that has the extensions included, not just add them to the environment.
