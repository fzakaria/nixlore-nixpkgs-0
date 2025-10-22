From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-cpp-stl-runtime: init at 0.11
Date: Wed, 22 Oct 2025 13:05:45 +0000
Message-ID: <454243.r3365586433@nixpkgs.nixlore.dev>
In-Reply-To: <454243@nixpkgs.nixlore.dev>
References: <454243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454243#pullrequestreview-3365586433
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Would it be better to move the header files and pkgconfig into the `dev` output, since the shared library is likely to be used independently?

```nix
outputs = [ "out" "dev" ];
```

2. The current package description conflicts with the rule [Not start with the package name.](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes), but I’m not sure what a better description should be.
