From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Wed, 10 Jun 2026 19:18:40 +0000
Message-ID: <525155.c4673626076@nixpkgs.nixlore.dev>
In-Reply-To: <525155@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#issuecomment-4673626076
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the pieces one at a time (`nix-build` instead of `nixpkgs-review`):

       > ERROR: version mismatch with package.json:
       > version = 2.3.0
       > +++++ cat gradio_client/package.json
       > {
       >      "name": "gradio_client",
       >       "version": "2.5.0",
       >    "description": "",
       >     "python": "true",
       >      "main_changeset": true,
       >        "private": true
       > }
       For full logs, run:
          nix log /nix/store/zg315li4r9ny8q5p21cjlscw09wcskzl-python3.13-gradio-client-2.3.0.drv
