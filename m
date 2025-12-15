From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Mon, 15 Dec 2025 11:02:54 +0000
Message-ID: <470163.c3655032761@nixpkgs.nixlore.dev>
In-Reply-To: <470163@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#issuecomment-3655032761
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     2. What about renaming this package ? `python-ciel` sounds to me like a python binding for [ciel package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ci/ciel/package.nix) which is unrelated to this package. What about renaming it to `pdk-ciel` ?

I'm not married to the name, what do you think @eljamm?
The existing nix ciel package refers to ciel-rs on Github, this python-ciel is called ciel on Github and ciel in pyp. Unfortunately both ciel-rs and this python-ceil add a ceil command to /usr/bin. What do you think?
