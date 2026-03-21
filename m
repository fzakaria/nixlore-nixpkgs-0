From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Sat, 21 Mar 2026 07:36:48 +0000
Message-ID: <494583.c4102773547@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4102773547
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last few pushes were:

- adding the *PATH* into the wrapper to allow *radosgw-admin* to be called
- noop to trigger the GHA runner which found a spurious and decided to pick it up
- rebase for #490624 which took a detour via *staging* and hit HEAD now causing a merge conflict
  - also adding in easily clickable links to the related PRs for the patches
    - including my upstream patch one which is a superset of the in-tree patch
