From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.backrefs: 6.1 -> 6.2
Date: Wed, 25 Feb 2026 00:47:19 +0000
Message-ID: <493386.c3955660383@nixpkgs.nixlore.dev>
In-Reply-To: <493386@nixpkgs.nixlore.dev>
References: <493386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493386#issuecomment-3955660383
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493386`
Commit: [`4553b23043f76aaddc66049e93fc81bc699ec22f`](https://github.com/NixOS/nixpkgs/commit/4553b23043f76aaddc66049e93fc81bc699ec22f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4553b23043f76aaddc66049e93fc81bc699ec22f..pull/493386/head))
Merge: [`00d7cfd0704e23cc7abde3215c6ae85137ab1844`](https://github.com/NixOS/nixpkgs/commit/00d7cfd0704e23cc7abde3215c6ae85137ab1844)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22375623823

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493386-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/px4a7wz301pv0k05r90kfaxyld0sdn2b-python3.13-copier-9.11.3 \
  /nix/store/ckynd5dmdw3h5lklh7x9p74mkd19ivq5-python3.13-copier-9.11.3-dist \
  /nix/store/3d9mhlbbj12c6ab1h0zr1x5nhz5nrpmm-hydrus-660 \
  /nix/store/x6gn7kawhi806pjr1k95bcjm0icim45x-hydrus-660-doc \
  /nix/store/g5qxns2w9g6alhwy508q791zsl0lgjk2-internalallthethings-0-unstable-2025-11-27 \
  /nix/store/xs2b4f1inm6cgx4m7s78h5v3qwwys92g-internalallthethings-0-unstable-2025-11-27-doc \
  /nix/store/kwgj3k5sf2gfl7fm02gvia26r2a9xpp8-netbox-4.4.9 \
  /nix/store/8g9lk56lwm4b304kirv7kpfn4ddj678w-ntfy-sh-2.15.0 \
  /nix/store/y7gysrrahf5m68ky5hkhzi8lsk21rka8-payloadsallthethings-2025.1 \
  /nix/store/vjarz7gcv9zq0wayi52bx88hb7sbxs81-payloadsallthethings-2025.1-doc \
  /nix/store/a2b8z9gv0fgqij7cj6v0g8hjfnynxhdl-python3.13-backrefs-6.2 \
  /nix/store/01dlwr40vbzwh74lhxr9jmdwxff14nc3-python3.13-backrefs-6.2-dist \
  /nix/store/5mqc4s14px4zk8489xy7ifvn53bp84sq-python3.13-canals-0.11.0 \
  /nix/store/g5khx30y8b9m6ybfabaj640g1dm3p45a-python3.13-canals-0.11.0-dist \
  /nix/store/4l9w9wacyygbrfrsckgzgvsizxdrq0kw-python3.13-copier-template-tester-2.2.0 \
  /nix/store/jbwp769df00k4mpx5i5w09d7rmz0lb5a-python3.13-copier-template-tester-2.2.0-dist \
  /nix/store/jal8g4lq9nal0fifqajc7nkac9ndikp2-python3.13-mkdocs-autorefs-1.4.4 \
  /nix/store/6rb6bl4qgwqlqjgg0ahxl515smybxb46-python3.13-mkdocs-autorefs-1.4.4-dist \
  /nix/store/9h5jcylzsinx3zlmvmam937pw06cpb0x-python3.13-mkdocs-awesome-nav-3.3.0 \
  /nix/store/4rqdv1wf28l4n1i11kdcr7nwni3bczri-python3.13-mkdocs-awesome-nav-3.3.0-dist \
  /nix/store/zzwh0f7310qwfbzxk37wdcbyd2cgnzvg-python3.13-mkdocs-glightbox-0.5.2 \
  /nix/store/cs9gnv0ls0f95gwbapc3mqi1h4vilqv4-python3.13-mkdocs-glightbox-0.5.2-dist \
  /nix/store/q8hryinsj6g206w95107g4kfrwfy5r7k-python3.13-mkdocs-jupyter-0.25.1 \
  /nix/store/rxlf4l2fimkddnir8h7gjqgvrkiw8q3b-python3.13-mkdocs-jupyter-0.25.1-dist \
  /nix/store/7ixrn0i00q9x67dp1g4zvcgh8jrjgncj-python3.13-mkdocs-macros-plugin-1.3.9 \
  /nix/store/1ls6phd8xqryl5jinim877rvz2vpxlam-python3.13-mkdocs-macros-plugin-1.3.9-dist \
  /nix/store/3aaca0dzyj8wq8laq18cciy99ji0yn7d-python3.13-mkdocs-material-9.7.1 \
  /nix/store/jsk93k7hf6pcazz6ds22in1wawm7pnjb-python3.13-mkdocs-material-9.7.1-dist \
  /nix/store/fxpr3gjh9ncmin9lk2mh7b55p9h6l5lj-python3.13-mkdocs-mermaid2-plugin-1.2.3 \
  /nix/store/1nlr24rhsj1vvfnsz25q15bsgg4mnz94-python3.13-mkdocs-mermaid2-plugin-1.2.3-dist \
  /nix/store/8fdj9ccx1hvq0rmf4sm8r4fxf6gg4ikk-python3.13-mkdocs-redoc-tag-0.2.0 \
  /nix/store/x7gahd0g88np44z6lhl3a6b7z4w5izwz-python3.13-mkdocs-redoc-tag-0.2.0-dist \
  /nix/store/g2r0v5mrd8i2d9zj79lj50k41985djml-python3.13-mkdocs-section-index-0.3.10 \
  /nix/store/50hyspva31a6s5mal7q07jrmy6wb5dmy-python3.13-mkdocs-section-index-0.3.10-dist \
  /nix/store/ch7vgq9dhfgd6ml39ihvd4s1avx2vygi-python3.13-mkdocs-table-reader-plugin-3.1.0 \
  /nix/store/p7fwkj5821m59v1d7br75g137gdzdsnj-python3.13-mkdocs-table-reader-plugin-3.1.0-dist \
  /nix/store/pyg4c0qwwq9zv0261prl6v3xghfzp8y0-python3.13-mkdocstrings-1.0.3 \
  /nix/store/bljdv15i2rakr6m6licpdxi96f2c4b7q-python3.13-mkdocstrings-python-2.0.2 \
  /nix/store/431lg7jlli7aw390yfy4nz9fizqm4w0p-python3.13-mkdocstrings-python-2.0.2-dist \
  /nix/store/g4pw8kngdn1wqz9widpkmw0362n3ycmp-python3.13-mkdocstrings-1.0.3-dist \
  /nix/store/flizywfrhkv4q25249s2i265ddxyfn50-python3.13-netbox-attachments-10.0.1 \
  /nix/store/qyh0f9y467w438zihh7sszfadx224da9-python3.13-netbox-attachments-10.0.1-dist \
  /nix/store/83g27rrpi481ma92nh80sm1sv7arp6ym-python3.13-netbox-bgp-0.18.0 \
  /nix/store/77a0k929avia6ah33h8src7480lyw4rz-python3.13-netbox-bgp-0.18.0-dist \
  /nix/store/zkdabh7dcr20apkr86gzlb6mld99qn7f-python3.13-netbox-contract-2.4.4 \
  /nix/store/10svq7hihh2nj9cf9b7yyi2h3s3yj34v-python3.13-netbox-contract-2.4.4-dist \
  /nix/store/0sczdzifqw8vcfcvd818h5lmdvm9h9hs-python3.13-netbox-floorplan-plugin-0.9.0 \
  /nix/store/3lrxyg6g1hwvn4glbrna7wylarf5ipr4-python3.13-netbox-floorplan-plugin-0.9.0-dist \
  /nix/store/9hvwppj6hw7m4ij7as950wr7j4728wmv-python3.13-netbox-interface-synchronization-4.1.7 \
  /nix/store/vj8iv21nd9ra136d48pfhm6j1rsifz4q-python3.13-netbox-interface-synchronization-4.1.7-dist \
  /nix/store/wz31l9iwwm7kd5z6cjx4v4rg2s1bhg1b-python3.13-netbox-napalm-plugin-0.3.4 \
  /nix/store/psgm2bazqyi5qq185w4dcscgk986bzzp-python3.13-netbox-napalm-plugin-0.3.4-dist \
  /nix/store/4qp8j6xm3jpddn67d8a02jmy5rhjg4rn-python3.13-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/d07z9js8m7kh09zv3f7wgn3wsr8pxv8w-python3.13-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/1wk31laywswwslqx1k24mq2sapjm1mdh-python3.13-netbox-qrcode-0.0.20 \
  /nix/store/xzg6jwmg0dq3yjm1mljjgafiiddgqgyf-python3.13-netbox-qrcode-0.0.20-dist \
  /nix/store/8dmmwiwnx37jf576db7vxd943bb54nbz-python3.13-netbox-reorder-rack-1.1.4 \
  /nix/store/9w8j7cisg5cbzjx9sqf7llkn1jy8x2m5-python3.13-netbox-reorder-rack-1.1.4-dist \
  /nix/store/yzlk4mxg57ca2xb672kma03yjsnngwx4-python3.13-netbox-routing-0.3.2 \
  /nix/store/n0gqbqz2fws2wn0hmijxflbl9f27dbvq-python3.13-netbox-routing-0.3.2-dist \
  /nix/store/mxzlw8hympk8qwlhpz8baxrg75iml59l-python3.13-netbox-topology-views-4.5.0 \
  /nix/store/gf6g18fgln5n9wg7c7ipmdhvjdzmjyy1-python3.13-netbox-topology-views-4.5.0-dist \
  /nix/store/pm0my3mybrpz4n3lrrz0vg96a9wr56ay-python3.14-netbox-bgp-0.18.0 \
  /nix/store/y84himkbmgwpq47ry40bw4xiyb8w3yli-python3.14-netbox-bgp-0.18.0-dist \
  /nix/store/b8kk8j06k381maglnc9ll23n9k6k780k-python3.14-netbox-documents-0.7.4 \
  /nix/store/0h0qf8j696ggd7jl2i76kvjaxjnpfsji-python3.14-netbox-documents-0.7.4-dist \
  /nix/store/kv8mff74dvqzd29dk4rr3ggc3a7ch08d-python3.14-netbox-interface-synchronization-4.1.7 \
  /nix/store/y5sxg3v4cx202f33b4ymdi2g975v44pn-python3.14-netbox-interface-synchronization-4.1.7-dist \
  /nix/store/9d456gg1v8b2dwzykikfncz0984p3wpz-python3.14-netbox-plugin-prometheus-sd-1.2.0 \
  /nix/store/v96k37m8mg95248vyqxx94i51f4f5zwd-python3.14-netbox-plugin-prometheus-sd-1.2.0-dist \
  /nix/store/62xzlc81cn4kvbkiiwyn7yzwbh7bb3px-python3.14-netbox-qrcode-0.0.20 \
  /nix/store/sfk59i268clr2ybsg53k0mf2nyjbhcs1-python3.14-netbox-qrcode-0.0.20-dist \
  /nix/store/7qgm89yz7bwvddxp2zlkgs0jcfy8zcip-python3.14-netbox-reorder-rack-1.1.4 \
  /nix/store/icqc3i9f4pyvb4bdxqkbf1j7iw2nb5w1-python3.14-netbox-reorder-rack-1.1.4-dist \
  /nix/store/7frl3sx64d697lbappmz96ljb31kxnr2-python3.14-netbox-routing-0.3.2 \
  /nix/store/lj60z8fgzqv42mdns5y4c6har5lda0hg-python3.14-netbox-routing-0.3.2-dist
```
---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 110 packages failed to build:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- hydrus
- hydrus.doc
- internalallthethings
- internalallthethings.doc
- netbox (netbox_4_4)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python313Packages.backrefs
- python313Packages.backrefs.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-macros-plugin.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python314Packages.backrefs
- python314Packages.backrefs.dist
- python314Packages.canals
- python314Packages.canals.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-autorefs.dist
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-awesome-nav.dist
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-glightbox.dist
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-jupyter.dist
- python314Packages.mkdocs-macros-plugin
- python314Packages.mkdocs-macros-plugin.dist
- python314Packages.mkdocs-material
- python314Packages.mkdocs-material.dist
- python314Packages.mkdocs-mermaid2-plugin
- python314Packages.mkdocs-mermaid2-plugin.dist
- python314Packages.mkdocs-redoc-tag
- python314Packages.mkdocs-redoc-tag.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist
- python314Packages.mkdocs-table-reader-plugin
- python314Packages.mkdocs-table-reader-plugin.dist
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.mkdocstrings-python.dist
- python314Packages.mkdocstrings.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist

---

Error logs: `x86_64-linux`

python313Packages.backrefs
<pre>            return &#x27;X&#x27;

        def slow_replace(m):
            start = time.time()
            while True:
                elapsed = time.time() - start
                if elapsed &gt;= 0.5:
                    break
            return &#x27;X&#x27;

        self.assertEqual(regex.sub(r&#x27;[a-z]&#x27;, fast_replace, &#x27;abcdef&#x27;, timeout=2), &#x27;XXXXXX&#x27;)

&gt;       with pytest.raises(TimeoutError) as excinfo:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;

tests/test_bregex.py:1956: Failed
=========================== short test summary info ============================
FAILED tests/test_bregex.py::TestExceptions::test_timeout - Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;
======================== 1 failed, 566 passed in 6.81s =========================</pre>

python314Packages.backrefs
<pre>            return &#x27;X&#x27;

        def slow_replace(m):
            start = time.time()
            while True:
                elapsed = time.time() - start
                if elapsed &gt;= 0.5:
                    break
            return &#x27;X&#x27;

        self.assertEqual(regex.sub(r&#x27;[a-z]&#x27;, fast_replace, &#x27;abcdef&#x27;, timeout=2), &#x27;XXXXXX&#x27;)

&gt;       with pytest.raises(TimeoutError) as excinfo:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;

tests/test_bregex.py:1956: Failed
=========================== short test summary info ============================
FAILED tests/test_bregex.py::TestExceptions::test_timeout - Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;
======================== 1 failed, 566 passed in 7.68s =========================</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 34 packages failed to build:

- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python314Packages.backrefs
- python314Packages.backrefs.dist
- python314Packages.canals
- python314Packages.canals.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-autorefs.dist
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-awesome-nav.dist
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-glightbox.dist
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-jupyter.dist
- python314Packages.mkdocs-macros-plugin
- python314Packages.mkdocs-macros-plugin.dist
- python314Packages.mkdocs-material
- python314Packages.mkdocs-material.dist
- python314Packages.mkdocs-mermaid2-plugin
- python314Packages.mkdocs-mermaid2-plugin.dist
- python314Packages.mkdocs-redoc-tag
- python314Packages.mkdocs-redoc-tag.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist
- python314Packages.mkdocs-table-reader-plugin
- python314Packages.mkdocs-table-reader-plugin.dist
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.mkdocstrings-python.dist
- python314Packages.mkdocstrings.dist

  :white_check_mark: 76 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- hydrus
- hydrus.doc
- internalallthethings
- internalallthethings.doc
- netbox (netbox_4_4)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python313Packages.backrefs
- python313Packages.backrefs.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-macros-plugin.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist

---

Error logs: `aarch64-linux`

python314Packages.backrefs
<pre>            return &#x27;X&#x27;

        def slow_replace(m):
            start = time.time()
            while True:
                elapsed = time.time() - start
                if elapsed &gt;= 0.5:
                    break
            return &#x27;X&#x27;

        self.assertEqual(regex.sub(r&#x27;[a-z]&#x27;, fast_replace, &#x27;abcdef&#x27;, timeout=2), &#x27;XXXXXX&#x27;)

&gt;       with pytest.raises(TimeoutError) as excinfo:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;

tests/test_bregex.py:1956: Failed
=========================== short test summary info ============================
FAILED tests/test_bregex.py::TestExceptions::test_timeout - Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;
======================== 1 failed, 566 passed in 5.10s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 90 packages failed to build:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- hydrus
- hydrus.doc
- internalallthethings
- internalallthethings.doc
- netbox (netbox_4_4)
- ntfy-sh
- payloadsallthethings
- payloadsallthethings.doc
- python313Packages.backrefs
- python313Packages.backrefs.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mkdocs-macros-plugin
- python313Packages.mkdocs-macros-plugin.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.mkdocs-table-reader-plugin
- python313Packages.mkdocs-table-reader-plugin.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python314Packages.backrefs
- python314Packages.backrefs.dist
- python314Packages.canals
- python314Packages.canals.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
- python314Packages.mkdocs-autorefs
- python314Packages.mkdocs-autorefs.dist
- python314Packages.mkdocs-awesome-nav
- python314Packages.mkdocs-awesome-nav.dist
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-glightbox.dist
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-jupyter.dist
- python314Packages.mkdocs-macros-plugin
- python314Packages.mkdocs-macros-plugin.dist
- python314Packages.mkdocs-material
- python314Packages.mkdocs-material.dist
- python314Packages.mkdocs-mermaid2-plugin
- python314Packages.mkdocs-mermaid2-plugin.dist
- python314Packages.mkdocs-redoc-tag
- python314Packages.mkdocs-redoc-tag.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist
- python314Packages.mkdocs-table-reader-plugin
- python314Packages.mkdocs-table-reader-plugin.dist
- python314Packages.mkdocstrings
- python314Packages.mkdocstrings-python
- python314Packages.mkdocstrings-python.dist
- python314Packages.mkdocstrings.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist

---

Error logs: `aarch64-darwin`

python313Packages.backrefs
<pre>            return &#x27;X&#x27;

        def slow_replace(m):
            start = time.time()
            while True:
                elapsed = time.time() - start
                if elapsed &gt;= 0.5:
                    break
            return &#x27;X&#x27;

        self.assertEqual(regex.sub(r&#x27;[a-z]&#x27;, fast_replace, &#x27;abcdef&#x27;, timeout=2), &#x27;XXXXXX&#x27;)

&gt;       with pytest.raises(TimeoutError) as excinfo:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;

tests/test_bregex.py:1956: Failed
=========================== short test summary info ============================
FAILED tests/test_bregex.py::TestExceptions::test_timeout - Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;
======================== 1 failed, 566 passed in 7.51s =========================</pre>

python314Packages.backrefs
<pre>            return &#x27;X&#x27;

        def slow_replace(m):
            start = time.time()
            while True:
                elapsed = time.time() - start
                if elapsed &gt;= 0.5:
                    break
            return &#x27;X&#x27;

        self.assertEqual(regex.sub(r&#x27;[a-z]&#x27;, fast_replace, &#x27;abcdef&#x27;, timeout=2), &#x27;XXXXXX&#x27;)

&gt;       with pytest.raises(TimeoutError) as excinfo:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;

tests/test_bregex.py:1956: Failed
=========================== short test summary info ============================
FAILED tests/test_bregex.py::TestExceptions::test_timeout - Failed: DID NOT RAISE &lt;class &#x27;TimeoutError&#x27;&gt;
======================== 1 failed, 566 passed in 7.40s =========================</pre>
