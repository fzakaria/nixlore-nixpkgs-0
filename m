From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkpad-scripts: migrate to by-name, modernize
Date: Fri, 26 Dec 2025 17:27:27 +0000
Message-ID: <474355.c3693142059@nixpkgs.nixlore.dev>
In-Reply-To: <474355@nixpkgs.nixlore.dev>
References: <474355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474355#issuecomment-3693142059
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this as a warning. Not sure if it's an upstream issue or not.
```
➜ thinkpad-config 
/nix/store/v3spj9i74n8p61wzasmi997r24fh1f87-python3.13-thinkpad-scripts-4.12.0/lib/python3.13/site-packages/tps/config.py:21: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  import pkg_resources
  ```
