From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: update dependencies
Date: Tue, 14 Apr 2026 16:51:51 +0000
Message-ID: <504236.c4245676722@nixpkgs.nixlore.dev>
In-Reply-To: <504236@nixpkgs.nixlore.dev>
References: <504236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504236#issuecomment-4245676722
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I just updated my system and cmake is in my closure?

```
❯  nix why-depends /run/current-system nixpkgs#cmake
/nix/store/i9s6wcnxdllbzd077v4bixs621dz9y2a-nixos-system-Ainz-NIX-26.05.20260409.4c1018d
└───/nix/store/z4jk6zn8phjb621qsb14a9dq6x5x3wvc-etc
    └───/nix/store/1w4c28h488xm9j62w650pra9vwd0wvkl-user-environment
        └───/nix/store/j2gkkw9b3h7bbs2qjpnpprwqi1cngi3l-home-manager-path
            └───/nix/store/q5sivxr95q46qlf6926pxzj26w085wyz-libreoffice-26.2.1.2-wrapped
                └───/nix/store/547mycbxfj75l1ws74ccbqg662r1p9pb-libreoffice-26.2.1.2
                    └───/nix/store/i1x7yc9yhn86gwfc4b6nvp36m3qbph57-python3.13-afdko-4.0.2
                        └───/nix/store/q800b7nrqa8csf2gcds2i83w1icsda5w-cmake-4.1.2
```
