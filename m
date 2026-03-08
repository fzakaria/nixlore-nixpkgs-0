From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-gitlab: 7.1.0 -> 8.1.0
Date: Sun, 08 Mar 2026 04:40:04 +0000
Message-ID: <449872.c4018317755@nixpkgs.nixlore.dev>
In-Reply-To: <449872@nixpkgs.nixlore.dev>
References: <449872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449872#issuecomment-4018317755
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449872`
Commit: [`06710eadbb77ca4ab33a64d18667ba235c6513e0`](https://github.com/NixOS/nixpkgs/commit/06710eadbb77ca4ab33a64d18667ba235c6513e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06710eadbb77ca4ab33a64d18667ba235c6513e0..pull/449872/head))
Merge: [`740b4e4e364d9730e9b173119d34bde902abaff6`](https://github.com/NixOS/nixpkgs/commit/740b4e4e364d9730e9b173119d34bde902abaff6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22811197404

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449872-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r5pnxv8m8d68szd1zry7w2f7r0i8w2rf-python3.13-datalad-gooey-unstable-2024-02-20 \
  /nix/store/z0ykyfpf73plla1j8v2a5w2sl5ivbxdd-python3.13-datalad-gooey-unstable-2024-02-20-dist \
  /nix/store/j7hhrki9dq9yc329raghly14db6j63ii-python3.13-datalad-1.3.1 \
  /nix/store/jckj4b1g0w3kacbj2737p7wz6hlvhjw5-python3.13-datalad-1.3.1-dist \
  /nix/store/1h890873nzn1lax14g4vq2n9dmvmz9f2-gitlab-art-0.5.0 \
  /nix/store/g2dgs688mz8i11gnlh3hpsxgz2yg9lj1-gitlab-art-0.5.0-dist \
  /nix/store/8j6w1r1ryjv3gkwy02963ipdxd33r5xk-marge-bot-1.0.0 \
  /nix/store/f4g2cy9zwvpidvy2w24858bnnlvqvzk4-marge-bot-1.0.0-dist \
  /nix/store/07srhasnhn50x3a4k04bsicc8yvskwpy-packj-0.15-beta \
  /nix/store/fqmdiw45700hswg6p9jsaf0zy93mxavf-packj-0.15-beta-dist \
  /nix/store/w743zv9ms643s27c15p7dgipzvwfka0n-python3.13-datalad-next-1.6.0-unstable-2025-07-04 \
  /nix/store/6bjmp51prfvnhw3n5w9apiznicn7cfhf-python3.13-datalad-next-1.6.0-unstable-2025-07-04-dist \
  /nix/store/jy8493b82m80vqm7msxq8c532q86q0rp-python3.13-heudiconv-1.3.4 \
  /nix/store/0v9n58bb1wacp11jfis7chiavcb7qyvl-python3.13-heudiconv-1.3.4-dist \
  /nix/store/r67k5ypha1kzd4wc3na3q9b4vynzg66k-python3.13-python-gitlab-8.1.0 \
  /nix/store/x6f2qcangxiv3mrl1sapybi0k5g72mzx-python3.13-python-gitlab-8.1.0-dist \
  /nix/store/bsk1fhknd5427fr6c9565cc8zgasxnw9-python3.14-datalad-gooey-unstable-2024-02-20 \
  /nix/store/41l8rdh4jy059w328qz5fs61dksil8nm-python3.14-datalad-gooey-unstable-2024-02-20-dist \
  /nix/store/a2jm5szl05lsyrd6wb7bz0isijnfnfwq-python3.14-datalad-next-1.6.0-unstable-2025-07-04 \
  /nix/store/0v3zfhjls1brn1r5zxlb0n33a88x8b77-python3.14-datalad-next-1.6.0-unstable-2025-07-04-dist \
  /nix/store/bw3562x0xcxavj2bk49r99c78zppg4fy-python3.14-datalad-1.3.1 \
  /nix/store/5ff0qylyk9kmqirb9ph60kb89f78yl4m-python3.14-datalad-1.3.1-dist \
  /nix/store/hg5d4b598hj6n6iyd0njxbigr7ynmk6q-python3.14-heudiconv-1.3.4 \
  /nix/store/zkb5k33c2xcn6606p5yfkjx3brlgswid-python3.14-heudiconv-1.3.4-dist \
  /nix/store/k771p75sap3mnccjvxrbxcdsh1rrw5fk-python3.14-python-gitlab-8.1.0 \
  /nix/store/jhp8dcjm5rzcmv1v9j4b9fcrwkk18c1v-python3.14-python-gitlab-8.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449872-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ickwyjzsbqk8c0m15srkzdq1r8k5zp2r-python3.13-datalad-1.3.1 \
  /nix/store/2zrj58wafvr441xcw4gkwj3i4wr8m75n-python3.13-datalad-gooey-unstable-2024-02-20 \
  /nix/store/c9kgd06c8d413fm3lwyq3k226b4y16m7-python3.13-datalad-gooey-unstable-2024-02-20-dist \
  /nix/store/ca21qjl5zzcii4n3s7s87pq4bf74jqrb-python3.13-datalad-1.3.1-dist \
  /nix/store/4w8qk6jrr9bca4nnmpmz5k89gj5bx2ak-gitlab-art-0.5.0 \
  /nix/store/ln6g9630cjp0ri7qw6f9fj6lr3ngvmjn-gitlab-art-0.5.0-dist \
  /nix/store/dkdjhqqsd7yz0qwr6ch5br18kpjqqqmn-marge-bot-1.0.0 \
  /nix/store/g8qh6m8ldzzvhy4kfjinyl8gylylqyaa-marge-bot-1.0.0-dist \
  /nix/store/fxrbp0zfbrilbn9yan8gkkwcc4hr3222-packj-0.15-beta \
  /nix/store/f9hwc55mffg3g8gqk948gq5y6fxisxgl-packj-0.15-beta-dist \
  /nix/store/khjzq8bvyxyvqs0qlv94wg91hj1ma38h-python3.13-datalad-next-1.6.0-unstable-2025-07-04 \
  /nix/store/gz4jqnrhh7l5izh2kc21g9d80rqlnsq0-python3.13-datalad-next-1.6.0-unstable-2025-07-04-dist \
  /nix/store/26qfmsl38rlfx67j6l8dz8xmiv6i20af-python3.13-heudiconv-1.3.4 \
  /nix/store/cs7zhsxi35myy1261w60k9a9xv2b0s36-python3.13-heudiconv-1.3.4-dist \
  /nix/store/ks6hb0c04m4p0q94rldgkpiahzw3mk28-python3.13-python-gitlab-8.1.0 \
  /nix/store/4qkg50lfzpprh2yh3gidmcvbkcx7gw8x-python3.13-python-gitlab-8.1.0-dist \
  /nix/store/dxfj72sfivsxgsm4wd6gjln8p71276z9-python3.14-datalad-1.3.1 \
  /nix/store/ivdwzpfb1cmf3k5a6fgxc66k9q4244nz-python3.14-datalad-gooey-unstable-2024-02-20 \
  /nix/store/rplmw6hd0g204k2g1l8frmwj22xgl1b8-python3.14-datalad-gooey-unstable-2024-02-20-dist \
  /nix/store/76qgd5jf6gxb2pkzy7lg5gkvpa7012y7-python3.14-datalad-next-1.6.0-unstable-2025-07-04 \
  /nix/store/nikv0szvnyz9r75zbmbiwq1ma7d4vif7-python3.14-datalad-next-1.6.0-unstable-2025-07-04-dist \
  /nix/store/6bxyyxqz29m58vpnh8qhg50020vs55jn-python3.14-datalad-1.3.1-dist \
  /nix/store/d6a24niahv3135i4281l007b4rspyb6d-python3.14-heudiconv-1.3.4 \
  /nix/store/pi9xmkhkv9681kbiv40pljk9qprqrg2k-python3.14-heudiconv-1.3.4-dist \
  /nix/store/w2m914p6c5c1b49632mwh3zh1zz942zw-python3.14-python-gitlab-8.1.0 \
  /nix/store/3l4mkxywysa7z2zgx0p230fk389qh2px-python3.14-python-gitlab-8.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449872-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pvwdm4mrpvqhdlxkirf0zd6q9md49nqp-python3.13-datalad-1.3.1 \
  /nix/store/4ld5lf336iw0xifd1rj73diwyzx0xy0y-python3.13-datalad-1.3.1-dist \
  /nix/store/gbs24g5y0rwbrlslrnwn7xhq3w7njv57-gitlab-art-0.5.0 \
  /nix/store/32q8y5x67fsgp4q4i0j0hg4wr8026xwf-gitlab-art-0.5.0-dist \
  /nix/store/n3985iq4yq3psmp22dnlfpgps8appm9g-marge-bot-1.0.0 \
  /nix/store/k0ykr95hsa9xidmdyk3sa7wqad1xl5dy-marge-bot-1.0.0-dist \
  /nix/store/4j9hav3q1f0g4vfrq4jdwbzw2gb1sv91-packj-0.15-beta \
  /nix/store/bvvgqxgqk89ggkyigw58ns4d7s8y61d9-packj-0.15-beta-dist \
  /nix/store/vk7j89cgggkhfh5fzy19m37zdw2aqn37-python3.13-python-gitlab-8.1.0 \
  /nix/store/v2lp8bpjhhxz1fhwccwlrlhfvzwhwdhh-python3.13-python-gitlab-8.1.0-dist \
  /nix/store/y8xw286iq3abg8pk71616b1v4bv6961q-python3.14-python-gitlab-8.1.0 \
  /nix/store/cr351gkap8hq1s2f765bh5hg81d596sl-python3.14-python-gitlab-8.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449872-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vg8qwy5cl5frn0qcwz9calhk65h4m2cy-python3.13-datalad-1.3.1 \
  /nix/store/pbkdv6qjdsvx2zmzd3bgb0ski0q5xbnf-python3.13-datalad-1.3.1-dist \
  /nix/store/dsxq99skifflcigv7bnl9xvdjxls8314-gitlab-art-0.5.0 \
  /nix/store/ndr5qnm9m588j2wyv77i9xsdx46gg2fi-gitlab-art-0.5.0-dist \
  /nix/store/rwrcs34rbl6f4sgpqw5gvj77ra92xcv6-marge-bot-1.0.0 \
  /nix/store/xrfnrkmxg2abchgqqbva9sad05bhv95g-marge-bot-1.0.0-dist \
  /nix/store/0qgv94n8y2z59ap27npm7f5prchq3z31-packj-0.15-beta \
  /nix/store/ndxraazavrvwmwpqd0qyqgm3dj7xchvv-packj-0.15-beta-dist \
  /nix/store/371zr94pr0pqm3bh0fvxnmzpczxbiwpl-python3.13-python-gitlab-8.1.0 \
  /nix/store/slgzsj4yda6hp3mzg6cwnjyv9i9d51ms-python3.13-python-gitlab-8.1.0-dist \
  /nix/store/7dynfyknxjvv032v3kkk7smwz943kx26-python3.14-datalad-1.3.1 \
  /nix/store/qanzmj2xs6ia3mndfai4c85wpwd6nbr3-python3.14-datalad-1.3.1-dist \
  /nix/store/j9h77sxlgvqr80a2x74285ja5i0mqmdx-python3.14-python-gitlab-8.1.0 \
  /nix/store/1j87kwg0rhrx0zg5jvyai3fz8pamr4vx-python3.14-python-gitlab-8.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- gitlab-art
- gitlab-art.dist
- marge-bot
- marge-bot.dist
- packj
- packj.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.python-gitlab
- python313Packages.python-gitlab.dist
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.datalad.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.python-gitlab
- python314Packages.python-gitlab.dist

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- gitlab-art
- gitlab-art.dist
- marge-bot
- marge-bot.dist
- packj
- packj.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.python-gitlab
- python313Packages.python-gitlab.dist
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.datalad.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.python-gitlab
- python314Packages.python-gitlab.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.datalad.dist

  :white_check_mark: 12 packages built:

- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- gitlab-art
- gitlab-art.dist
- marge-bot
- marge-bot.dist
- packj
- packj.dist
- python313Packages.python-gitlab
- python313Packages.python-gitlab.dist
- python314Packages.python-gitlab
- python314Packages.python-gitlab.dist

---

Error logs: `x86_64-darwin`

python313Packages.datalad-next
<pre>ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_delete - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload_errors - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_custom_http_headers_via_config - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_size_less_progress_reporting - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_header_adding - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_download - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_from_stdin - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_timeout - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_check_return_code - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_stat - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_delete - _queue.Empty
ERROR datalad_next/utils/tests/test_deprecated.py::test_deprecated - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_multihash - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_noophash - _queue.Empty
ERROR datalad_next/utils/tests/test_paramdictator.py::test_paramdictator - _queue.Empty
ERROR datalad_next/utils/tests/test_parse_www_authenticate.py::test_parse_www_authenticate - _queue.Empty
ERROR datalad_next/utils/tests/test_patch.py::test_patched_env - _queue.Empty
================ 38 deselected, 355 errors in 328.45s (0:05:28) ================</pre>

python314Packages.datalad
<pre>
        elapsed = time.time() - start_time
        # Ensure test runs fast (sleep is mocked) - fail if implementation changes
        # and starts sleeping for real
&gt;       assert elapsed &lt; 1.0, f&quot;Test took {elapsed:.1f}s, expected &lt; 1s (is sleep mocked?)&quot;
E       AssertionError: Test took 1.5s, expected &lt; 1s (is sleep mocked?)
E       assert 1.4657959938049316 &lt; 1.0

datalad/downloaders/tests/test_http.py:891: AssertionError
=============================== warnings summary ===============================
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
  /nix/build/nix-5750-945993601/source/datalad/distribution/tests/test_get.py:220: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad/downloaders/tests/test_http.py::test_server_error_retry - AssertionError: Test took 1.5s, expected &lt; 1s (is sleep mocked?)
= 1 failed, 1118 passed, 97 skipped, 3 xfailed, 1 xpassed, 3 warnings in 10783.46s (2:59:43) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist

  :white_check_mark: 14 packages built:

- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- gitlab-art
- gitlab-art.dist
- marge-bot
- marge-bot.dist
- packj
- packj.dist
- python313Packages.python-gitlab
- python313Packages.python-gitlab.dist
- python314Packages.datalad
- python314Packages.datalad.dist
- python314Packages.python-gitlab
- python314Packages.python-gitlab.dist

---

Error logs: `aarch64-darwin`

python313Packages.datalad-next
<pre>ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_delete - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload_errors - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_custom_http_headers_via_config - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_size_less_progress_reporting - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_header_adding - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_download - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_from_stdin - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_timeout - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_check_return_code - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_stat - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_delete - _queue.Empty
ERROR datalad_next/utils/tests/test_deprecated.py::test_deprecated - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_multihash - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_noophash - _queue.Empty
ERROR datalad_next/utils/tests/test_paramdictator.py::test_paramdictator - _queue.Empty
ERROR datalad_next/utils/tests/test_parse_www_authenticate.py::test_parse_www_authenticate - _queue.Empty
ERROR datalad_next/utils/tests/test_patch.py::test_patched_env - _queue.Empty
================ 38 deselected, 355 errors in 317.33s (0:05:17) ================</pre>

python314Packages.datalad-next
<pre>ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_delete - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload_errors - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_custom_http_headers_via_config - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_size_less_progress_reporting - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_header_adding - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_download - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_from_stdin - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_timeout - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_check_return_code - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_stat - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_delete - _queue.Empty
ERROR datalad_next/utils/tests/test_deprecated.py::test_deprecated - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_multihash - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_noophash - _queue.Empty
ERROR datalad_next/utils/tests/test_paramdictator.py::test_paramdictator - _queue.Empty
ERROR datalad_next/utils/tests/test_parse_www_authenticate.py::test_parse_www_authenticate - _queue.Empty
ERROR datalad_next/utils/tests/test_patch.py::test_patched_env - _queue.Empty
================ 38 deselected, 355 errors in 317.71s (0:05:17) ================</pre>
