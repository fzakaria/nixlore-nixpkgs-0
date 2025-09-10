From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.16.1 -> 1.16.6
Date: Wed, 10 Sep 2025 08:53:15 +0000
Message-ID: <440886.r3205146948@nixpkgs.nixlore.dev>
In-Reply-To: <440886@nixpkgs.nixlore.dev>
References: <440886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440886#pullrequestreview-3205146948
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The application crashes on x86_64-linux:
```
$ /nix/store/i95pvr2dai7nldbw3j21rb0lbq3n691a-liferea-1.16.3/bin/liferea
/nix/store/c8py2dbsnh71cjl15rv4iy49bla4696w-python3.13-pygobject-3.50.0/lib/python3.13/site-packages/gi/module.py:60: Warning: cannot register existing type 'GIRepository'
  repository = Repository.get_default()
/nix/store/c8py2dbsnh71cjl15rv4iy49bla4696w-python3.13-pygobject-3.50.0/lib/python3.13/site-packages/gi/module.py:60: Warning: cannot add private field to invalid (non-instantiatable) type '<invalid>'
  repository = Repository.get_default()
/nix/store/c8py2dbsnh71cjl15rv4iy49bla4696w-python3.13-pygobject-3.50.0/lib/python3.13/site-packages/gi/module.py:60: Warning: g_once_init_leave_pointer: assertion 'result != 0' failed
  repository = Repository.get_default()
/nix/store/c8py2dbsnh71cjl15rv4iy49bla4696w-python3.13-pygobject-3.50.0/lib/python3.13/site-packages/gi/module.py:60: Warning: g_object_new_with_properties: assertion 'G_TYPE_IS_OBJECT (object_type)' failed
  repository = Repository.get_default()
Segmentation fault         (core dumped) /nix/store/i95pvr2dai7nldbw3j21rb0lbq3n691a-liferea-1.16.3/bin/liferea
```
