From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Mon, 15 Dec 2025 07:59:27 +0000
Message-ID: <470163.c3654298676@nixpkgs.nixlore.dev>
In-Reply-To: <470163@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#issuecomment-3654298676
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @gonsolo 

1. Build works

```
nix-build -A python-ciel
/nix/store/h5xg52ibg8rz7grihi23141z1i53qqci-ciel-2.3.1
```

2. What about renaming this package ? `python-ciel` sounds to me like a python binding for [ciel package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ci/ciel/package.nix) which is unrelated to this package. What about renaming it to `pdk-ciel` ?
