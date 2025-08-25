From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffe: drop
Date: Mon, 25 Aug 2025 01:38:52 +0000
Message-ID: <436624.c3218569835@nixpkgs.nixlore.dev>
In-Reply-To: <436624@nixpkgs.nixlore.dev>
References: <436624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436624#issuecomment-3218569835
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval fail due to ref to caffe in python-packages.nix

```
  caffe = toPythonModule (
    pkgs.caffe.override {
      pythonSupport = true;
      inherit (self) python numpy boost;
    }
  );
```
