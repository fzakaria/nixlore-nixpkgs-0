From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygltf: 2.9.7 -> 3.0.0
Date: Sun, 29 Mar 2026 19:02:09 +0000
Message-ID: <504743.rc3006630249@nixpkgs.nixlore.dev>
In-Reply-To: <504743.patch.18bf9bff98cc@nixpkgs.nixlore.dev>
References: <504743@nixpkgs.nixlore.dev> <504743.patch.18bf9bff98cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504743#discussion_r3006630249
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "TINYGLTF_INSTALL_VENDOR" false)
    (lib.cmakeBool "TINYGLTF_BUILD_TESTS" true)
  ];

  doCheck = true;
```
