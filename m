From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycups: modernize and migrate to pyproject
Date: Fri, 22 May 2026 14:06:05 +0000
Message-ID: <523013.c4519410095@nixpkgs.nixlore.dev>
In-Reply-To: <523013@nixpkgs.nixlore.dev>
References: <523013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523013#issuecomment-4519410095
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diffoscope
--- /nix/store/h8dng9gpn6rbj9m7sw2x9f3i1ggzqwiy-python3.13-pycups-2.0.4
+++ /nix/store/459qpv7aw1xkg17bgz9a9r00xr3kqpah-python3.13-pycups-2.0.4
│   --- /nix/store/h8dng9gpn6rbj9m7sw2x9f3i1ggzqwiy-python3.13-pycups-2.0.4/lib
├── +++ /nix/store/459qpv7aw1xkg17bgz9a9r00xr3kqpah-python3.13-pycups-2.0.4/lib
│ │   --- /nix/store/h8dng9gpn6rbj9m7sw2x9f3i1ggzqwiy-python3.13-pycups-2.0.4/lib/python3.13
│ ├── +++ /nix/store/459qpv7aw1xkg17bgz9a9r00xr3kqpah-python3.13-pycups-2.0.4/lib/python3.13
│ │ │   --- /nix/store/h8dng9gpn6rbj9m7sw2x9f3i1ggzqwiy-python3.13-pycups-2.0.4/lib/python3.13/site-packages
│ │ ├── +++ /nix/store/459qpv7aw1xkg17bgz9a9r00xr3kqpah-python3.13-pycups-2.0.4/lib/python3.13/site-packages
│ │ │ │   --- /nix/store/h8dng9gpn6rbj9m7sw2x9f3i1ggzqwiy-python3.13-pycups-2.0.4/lib/python3.13/site-packages/pycups-2.0.4.dist-info
│ │ │ ├── +++ /nix/store/459qpv7aw1xkg17bgz9a9r00xr3kqpah-python3.13-pycups-2.0.4/lib/python3.13/site-packages/pycups-2.0.4.dist-info
│ │ │ │ │   --- /nix/store/h8dng9gpn6rbj9m7sw2x9f3i1ggzqwiy-python3.13-pycups-2.0.4/lib/python3.13/site-packages/pycups-2.0.4.dist-info/RECORD
│ │ │ │ ├── +++ /nix/store/459qpv7aw1xkg17bgz9a9r00xr3kqpah-python3.13-pycups-2.0.4/lib/python3.13/site-packages/pycups-2.0.4.dist-info/RECORD
│ │ │ │ │ @@ -1,6 +1,6 @@
│ │ │ │ │ -cups.cpython-313-x86_64-linux-gnu.so,sha256=cAsGlp6nVCse2l1OiDTwwncL4CCjNLzauHWoCgC4qtg,566304
│ │ │ │ │ +cups.cpython-313-x86_64-linux-gnu.so,sha256=IOKGgR20giXvJhU5rK4vX33EWjYIeUnAyWf25YuR_A0,566304
│ │ │ │ │  pycups-2.0.4.dist-info/METADATA,sha256=qN75V-R76S4Yw4M5mq8pt5x4wh7_MIFL8Pf-TZlK1-k,1381
│ │ │ │ │  pycups-2.0.4.dist-info/RECORD,,
│ │ │ │ │  pycups-2.0.4.dist-info/WHEEL,sha256=9XYzUtijUg4btZSQQ0KunQdyYJiz-jMhb8MWyr2YrFQ,105
│ │ │ │ │  pycups-2.0.4.dist-info/licenses/COPYING,sha256=gXf5dRMhNSbfLPYYTY_5hsZ1r7UU1OaKQEAQUhuIBkM,18092
│ │ │ │ │  pycups-2.0.4.dist-info/top_level.txt,sha256=cqzB4iGzrbWl2sp_ag-FIERpgl2p57zxaj-XJD_Onrw,5
```

Other than that, the output is identical
