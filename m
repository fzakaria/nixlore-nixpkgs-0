From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebeat8: 8.19.19 -> 8.19.24
Date: Fri, 23 Oct 2026 09:04:44 +0000
Message-ID: <554497.c6361400256@nixpkgs.nixlore.dev>
In-Reply-To: <554497@nixpkgs.nixlore.dev>
References: <554497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554497#issuecomment-6361400256
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554497`
Commit: [`e4c23e4cbfec48e4b1f3515de4687e9d5cb7e16a`](https://github.com/NixOS/nixpkgs/commit/e4c23e4cbfec48e4b1f3515de4687e9d5cb7e16a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4c23e4cbfec48e4b1f3515de4687e9d5cb7e16a..pull/554497/head))
Merge: [`848f461e195c0cf57657de97297a18f933e0f775`](https://github.com/NixOS/nixpkgs/commit/848f461e195c0cf57657de97297a18f933e0f775)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39926645267/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lba08ycrdzdl9gfgrbypfka4061018j9-filebeat-8.19.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9sdp94wzryzy4s63mwpnlp4gpc3hjkfc-filebeat-8.19.23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pi1gmcg4ixybza2drpymhzdvb8hs4hbx-filebeat-8.19.23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- filebeat8

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- filebeat8

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- filebeat8
