From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Freecad: Freecad V1.0.1 seg fault on loading project / starting new project
Date: Wed, 20 Aug 2025 21:34:37 +0000
Message-ID: <434706.c3208153788@nixpkgs.nixlore.dev>
In-Reply-To: <434706@nixpkgs.nixlore.dev>
References: <434706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434706#issuecomment-3208153788
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary workaround to run FreeCAD 1.0.0 (which does not have the same issue) - requires `devbox`:
```sh
mkdir old-freecad && cd old-freecad && devbox init && devbox gen direnv && devbox add freecad@1.0.0 && freecad
# anytime you cd into old-freecad, freecad 1.0.0 will be put in the path
```
