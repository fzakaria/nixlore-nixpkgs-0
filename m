From: "aadcg" <aadcg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SBCL: Please retain the version
Date: Mon, 17 Nov 2025 13:55:14 +0000
Message-ID: <461856.c3541951180@nixpkgs.nixlore.dev>
In-Reply-To: <461856@nixpkgs.nixlore.dev>
References: <461856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461856#issuecomment-3541951180
X-GitHub-Login: aadcg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for taking a look.

@hraban yes, when building from source, that does makes sense, but what I observed was `MAJOR.MINOR.PATCH.nixos`.

The reported issue was related to a CI pipeline that used `cachix/install-nix-actions`. 

```
    - uses: cachix/install-nix-action@v31
      with:
        nix_path: nixpkgs=channel:nixos-25.05
```

I'm afraid I can't reproduce the issue anymore... I'm baffled. I'm really sorry for the noise.
