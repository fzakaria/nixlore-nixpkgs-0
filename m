From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitfetch: init at 1.2.1
Date: Fri, 24 Oct 2025 09:15:41 +0000
Message-ID: <454978.r3375315672@nixpkgs.nixlore.dev>
In-Reply-To: <454978@nixpkgs.nixlore.dev>
References: <454978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454978#pullrequestreview-3375315672
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested $out/bin/gitfetch (have gh in path). Diff lgtm.
```
cat ./gitfetch 
#! /nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/g8prd3zysx5sgs90xk2hn29b2crcrdfm-python3.13-charset-normalizer-3.4.3/bin'':'/':'}
PATH='/nix/store/g8prd3zysx5sgs90xk2hn29b2crcrdfm-python3.13-charset-normalizer-3.4.3/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/hiqqbqn60d9i8hl3g1zwci66m1lk51mm-gitfetch-1.2.1/bin'':'/':'}
PATH='/nix/store/hiqqbqn60d9i8hl3g1zwci66m1lk51mm-gitfetch-1.2.1/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin'':'/':'}
PATH='/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
export PYTHONNOUSERSITE='true'
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/1bqff3apmh2qp2mk7hs4zv9ibvr5q0ic-gh-2.82.1/bin'':'/':'}
PATH='/nix/store/1bqff3apmh2qp2mk7hs4zv9ibvr5q0ic-gh-2.82.1/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
exec -a "$0" "/nix/store/hiqqbqn60d9i8hl3g1zwci66m1lk51mm-gitfetch-1.2.1/bin/.gitfetch-wrapped"  "$@"
```
Look better if move build-system before dependencies.

Reviewed-by: qbisi <qbisi@users.noreply.github.com>
