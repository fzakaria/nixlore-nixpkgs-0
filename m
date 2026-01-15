From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-msi: 7.0.0 -> 7.1.0
Date: Thu, 15 Jan 2026 07:26:30 +0000
Message-ID: <480173.r3664250164@nixpkgs.nixlore.dev>
In-Reply-To: <480173@nixpkgs.nixlore.dev>
References: <480173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480173#pullrequestreview-3664250164
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module has new runtime deps -> https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-msi_7.1.0/sdk/resources/azure-mgmt-msi/setup.py#L75-L79

The update to 2.82.0 of `azure-cli` should be part of this PR as 2.81.0 fails to build if `azure-mgmt-msi` is introduced.
```bash
       >   File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'azure.mgmt.msi.v2023_01_31'
```
