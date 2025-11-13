From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: the app is not starting
Date: Thu, 13 Nov 2025 17:52:16 +0000
Message-ID: <461072.c3529012052@nixpkgs.nixlore.dev>
In-Reply-To: <461072@nixpkgs.nixlore.dev>
References: <461072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461072#issuecomment-3529012052
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm actually running on the latest commit in both stable and unstable, and I've installed `prismlauncher` from the unstable channel
```
[nyxar@nixos home-manager]$ nix flake metadata | grep -E "nixpkgs|unstablePkgs"
warning: Git tree '/home/nyxar/.config/home-manager' is dirty
│   │   └───nixpkgs follows input 'ags/nixpkgs'
│   └───nixpkgs follows input 'nixpkgs'
│   └───nixpkgs follows input 'nixpkgs'
│   └───nixpkgs follows input 'nixpkgs'
├───nixpkgs: github:nixos/nixpkgs/c2448301fb856e351aab33e64c33a3fc8bcf637d?narHash=sha256-HiRDeUOD1VLklHeOmaKDzf%2B8Hb7vSWPVFcWwaTrpm%2BU%3D (2025-11-10 06:35:33)
│   │   └───nixpkgs-lib follows input 'nur/nixpkgs'
│   └───nixpkgs follows input 'nixpkgs'
│   ├───nixpkgs follows input 'nixpkgs'
│   │   └───nixpkgs-lib follows input 'stylix/nixpkgs'
│   ├───nixpkgs follows input 'nixpkgs'
│   │   ├───nixpkgs follows input 'stylix/nixpkgs'
│   │       └───nixpkgs follows input 'stylix/nur/nixpkgs'
└───unstable: github:NixOS/nixpkgs/9da7f1cf7f8a6e2a7cb3001b048546c92a8258b4?narHash=sha256-SlybxLZ1/e4T2lb1czEtWVzDCVSTvk9WLwGhmxFmBxI%3D (2025-11-11 06:55:43)
```
