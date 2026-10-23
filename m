From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] blink-qt: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 20:36:28 +0000
Message-ID: <578028.c6374234155@nixpkgs.nixlore.dev>
In-Reply-To: <578028@nixpkgs.nixlore.dev>
References: <578028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578028#issuecomment-6374234155
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix run github:zimbatm/nix-cacert-scan -- ./result
patterns: 309
files=46254 bytes=2305202666 findings=78
qtwebengine-6.11.2      /lib/libQt6WebEngineCore.so.6.11.2      128 roots       ECC G3,AAA
qtwebengine-6.11.2      /libexec/webenginedriver        119 roots       ECC G3
python3.13-httplib2-0.32.0      /lib/python3.13/site-packages/httplib2/cacerts.txt      40 roots        AAA
blink-qt-6.0.6  /share/blink/tls/ca.crt 125 roots       ECC G3,AAA
python3-3.13.15 /lib/python3.13/ensurepip/_bundled/pip-26.2.1-py3-none-any.whl!pip/_vendor/certifi/cacert.pem   115 roots       ECC G3
grpc-1.80.0     /share/grpc/roots.pem   126 roots       ECC G3,AAA

$ nix run github:zimbatm/nix-cacert-scan -- ./result
patterns: 309
files=46253 bytes=2304927731 findings=77
qtwebengine-6.11.2      /lib/libQt6WebEngineCore.so.6.11.2      128 roots       ECC G3,AAA
qtwebengine-6.11.2      /libexec/webenginedriver        119 roots       ECC G3
python3.13-httplib2-0.32.0      /lib/python3.13/site-packages/httplib2/cacerts.txt      40 roots        AAA
python3-3.13.15 /lib/python3.13/ensurepip/_bundled/pip-26.2.1-py3-none-any.whl!pip/_vendor/certifi/cacert.pem   115 roots       ECC G3
grpc-1.80.0     /share/grpc/roots.pem   126 roots       ECC G3,AAA
```
