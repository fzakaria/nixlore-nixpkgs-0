From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: attrTag usage helper
Date: Mon, 10 Nov 2025 11:11:53 +0000
Message-ID: <460322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460322
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the useful [`lib.types.attrTag`](https://nixos.org/manual/nixos/unstable/#sec-option-types-sums), which seems to cover the type checking part. But as for using those values, I have a hunch that some convenience could be easily added. Perhaps something like

```nix
{config, options, ...}: {
  config.bar = config.foo {
    a = v: v + 1;
    b = v: v + 2;
  };
}
```

Perhaps this could be an improvement upon long `if then else` expressions. And also safer because it must be exhaustive. And perhaps a catch-all case yada yada.

https://github.com/Thaigersprint/thaigersprint-2025/issues/2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460322
