From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyxattr: modernize and migrate to pyproject
Date: Fri, 22 May 2026 14:03:20 +0000
Message-ID: <523003.c4519389477@nixpkgs.nixlore.dev>
In-Reply-To: <523003@nixpkgs.nixlore.dev>
References: <523003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523003#issuecomment-4519389477
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diffoscope
--- /nix/store/7hb48z2bn8m76xpg8r4bdl5br6znxvdc-python3.13-pyxattr-0.8.1
+++ /nix/store/5kl7q3zqyq7f51fvrpycpzl2i95azrlz-python3.13-pyxattr-0.8.1
│   --- /nix/store/7hb48z2bn8m76xpg8r4bdl5br6znxvdc-python3.13-pyxattr-0.8.1/lib
├── +++ /nix/store/5kl7q3zqyq7f51fvrpycpzl2i95azrlz-python3.13-pyxattr-0.8.1/lib
│ │   --- /nix/store/7hb48z2bn8m76xpg8r4bdl5br6znxvdc-python3.13-pyxattr-0.8.1/lib/python3.13
│ ├── +++ /nix/store/5kl7q3zqyq7f51fvrpycpzl2i95azrlz-python3.13-pyxattr-0.8.1/lib/python3.13
│ │ │   --- /nix/store/7hb48z2bn8m76xpg8r4bdl5br6znxvdc-python3.13-pyxattr-0.8.1/lib/python3.13/site-packages
│ │ ├── +++ /nix/store/5kl7q3zqyq7f51fvrpycpzl2i95azrlz-python3.13-pyxattr-0.8.1/lib/python3.13/site-packages
│ │ │ │   --- /nix/store/7hb48z2bn8m76xpg8r4bdl5br6znxvdc-python3.13-pyxattr-0.8.1/lib/python3.13/site-packages/pyxattr-0.8.1.dist-info
│ │ │ ├── +++ /nix/store/5kl7q3zqyq7f51fvrpycpzl2i95azrlz-python3.13-pyxattr-0.8.1/lib/python3.13/site-packages/pyxattr-0.8.1.dist-info
│ │ │ │ │   --- /nix/store/7hb48z2bn8m76xpg8r4bdl5br6znxvdc-python3.13-pyxattr-0.8.1/lib/python3.13/site-packages/pyxattr-0.8.1.dist-info/RECORD
│ │ │ │ ├── +++ /nix/store/5kl7q3zqyq7f51fvrpycpzl2i95azrlz-python3.13-pyxattr-0.8.1/lib/python3.13/site-packages/pyxattr-0.8.1.dist-info/RECORD
│ │ │ │ │ @@ -1,6 +1,6 @@
│ │ │ │ │  pyxattr-0.8.1.dist-info/METADATA,sha256=Ile_XKE0nEpt9zLv7SScghW-I8JBnTfg1I4sFKGpRTE,1379
│ │ │ │ │  pyxattr-0.8.1.dist-info/RECORD,,
│ │ │ │ │  pyxattr-0.8.1.dist-info/WHEEL,sha256=9XYzUtijUg4btZSQQ0KunQdyYJiz-jMhb8MWyr2YrFQ,105
│ │ │ │ │  pyxattr-0.8.1.dist-info/licenses/COPYING,sha256=qb3eVhbs3R6YC0TzYGAO6Hg7H5m4zIOivrFjoKOQ6GE,26527
│ │ │ │ │  pyxattr-0.8.1.dist-info/top_level.txt,sha256=WNUj79KSRDMTkncL76L4vVWz71lFMtO42_lLcNxy5nQ,6
│ │ │ │ │ -xattr.cpython-313-x86_64-linux-gnu.so,sha256=FCS-U1Tj5YTWsQuNYryUnD9ZiT_1GQ13ghNgxEJIMdM,97848
│ │ │ │ │ +xattr.cpython-313-x86_64-linux-gnu.so,sha256=hNMQaO5GivGXiiKkFX6Ph_1n-cBtAgUazamwibyglR0,97848
```

Other than that, the output is identical before and after
