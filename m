From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: minor refactor
Date: Thu, 02 Jul 2026 15:47:32 +0000
Message-ID: <537519.c4867614731@nixpkgs.nixlore.dev>
In-Reply-To: <537519@nixpkgs.nixlore.dev>
References: <537519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537519#issuecomment-4867614731
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 @bokicoder 
```
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/6a52f5f766d518dd63db455caaae3195091dd50a?narHash=sha256-CymnuQ1E1ELCwcT80dxv5h6THqZBpBYyk2wK/gQjh4E%3D' (2026-07-02)
  → 'github:NixOS/nixpkgs/d37f185a9aaa85a83b9c4efecdbb46940fc22d70?narHash=sha256-mRXooEklglceJdTsxAe/lDhNIM14hGzPcd3q9WOM0Dk%3D' (2026-07-02)
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', '--find-file', 'nixos-system'], kwargs={'capture_output': True}, env=None, append_local_env=None
debug: nixos_rebuild.process: captured output with stdout='', stderr="error: file 'nixos-system' was not found in the Nix search path (add it using $NIX_PATH or -I)\n"
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."a7".config.system.build.toplevel', '-v', '--max-jobs', '32', '--keep-going', '--keep-failed'], kwargs={'stdout': -1}, env=None, append_local_env=None
warning: Git tree '/home/spiage/repos/spiage/nixos-config' is dirty
evaluation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-a7-26.11.20260702.d37f185'
         whose name attribute is located at «github:NixOS/nixpkgs/d37f185a9aaa85a83b9c4efecdbb46940fc22d70?narHash=sha256-mRXooEklglceJdTsxAe/lDhNIM14hGzPcd3q9WOM0Dk%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-a7-26.11.20260702.d37f185'
         at «github:NixOS/nixpkgs/d37f185a9aaa85a83b9c4efecdbb46940fc22d70?narHash=sha256-mRXooEklglceJdTsxAe/lDhNIM14hGzPcd3q9WOM0Dk%3D»/nixos/modules/system/activation/top-level.nix:63:7:
           62|       allowSubstitutes = false;
           63|       buildCommand = systemBuilder;
             |       ^
           64|

       … while evaluating the option `environment.etc.pipewire.source':

       … while evaluating definitions from `/nix/store/va9a7987pbb0v1n5z5vvabjx3fidggvx-source/nixos/modules/services/desktops/pipewire/pipewire.nix':

       … while evaluating the option `services.pipewire.extraConfig.client-rt':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.pipewire.extraConfig.client-rt' can no longer be used since it's been removed. `services.pipewire.extraConfig.client-rt` is no longer applicable, as `client-rt.conf` has been
       removed upstream. Please move your customizations to `services.pipewire.extraConfig.client`.
Traceback (most recent call last):
```
