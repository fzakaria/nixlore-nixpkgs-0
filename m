From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Sat, 18 Jul 2026 19:46:22 +0000
Message-ID: <543303.c5012669229@nixpkgs.nixlore.dev>
In-Reply-To: <543303@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#issuecomment-5012669229
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

       >        error: In module /nix/store/gny25l8gy9nqs1wcvpza20xg4nc4j7zv-source/nixos/modules/services/networking/bpfilter.nix: expected an option declaration at option path `networking.bpfilter.chains.*.config.name` but got an attribute set with type override
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
       >
       > Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
