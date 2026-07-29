From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.27.1 -> 1.28.0
Date: Wed, 29 Jul 2026 08:57:06 +0000
Message-ID: <547007.c5115386504@nixpkgs.nixlore.dev>
In-Reply-To: <547007@nixpkgs.nixlore.dev>
References: <547007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547007#issuecomment-5115386504
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream 1.28.0 depends on `onnx-src` 1.22.0, you might want to update it as well:

```nix
    onnx-src = fetchFromGitHub {
      name = "onnx-src";
      owner = "onnx";
      repo = "onnx";
      tag = "v1.22.0";
      hash = "sha256-gc65t/VN3kdvV9tiFoOk6Sw+OZe4Udgm3VcZPP9gzpE=";
    };
```
