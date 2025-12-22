From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paratype fonts
Date: Mon, 22 Dec 2025 01:55:50 +0000
Message-ID: <473042.c3679980982@nixpkgs.nixlore.dev>
In-Reply-To: <473042@nixpkgs.nixlore.dev>
References: <473042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473042#issuecomment-3679980982
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, now that we have `rootDir`, we could do something like
```nix
  src = fetchFromGitHub {
    owner = "google";
    repo = "fonts";
    rev = "0bd2d5599819aa0774f5ca64c8ac3f54ae3fd54f";
    hash = "sha256-44G9Pdi4GxeC9hzvCKuE7AmHyjVrjzalr3XZOgl3l6o=";
    rootDir = "ofl/ptsans";
  };
```
