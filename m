From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Mon, 15 Dec 2025 08:04:05 +0000
Message-ID: <470163.rc2618389105@nixpkgs.nixlore.dev>
In-Reply-To: <470163.rc2614898245@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev> <470163.rc2614898245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#discussion_r2618389105
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdk-ciel/package.nix b/pkgs/by-name/pd/pdk-ciel/package.nix

> From what I can see, this is a tool and not a library, so keeping it in `pkgs/by-name/py/python-ciel/package.nix` and using `python3Package` is the correct way. See the [python documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function).

I apologize for wrong recommendation. I've got confused by `python-ciel` name which looked to me as a python-module and I didn't properly check in the code.
