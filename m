From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.scenedetect: 0.6.6 -> 0.6.7.1
Date: Wed, 07 Jan 2026 15:53:04 +0000
Message-ID: <477598.c3719545132@nixpkgs.nixlore.dev>
In-Reply-To: <477598@nixpkgs.nixlore.dev>
References: <477598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477598#issuecomment-3719545132
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey! `buildPythonPackage` has a simpler way of relaxing a dependency error check. You can use [this option](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook) with `click` in the array. It would result in a much clearer and easier way to relax this dep check.
> 
> Example:
> 
> ```nix
> pythonRelaxDeps = [ "click" ];
> ```

well, I did search for an option just like that, but websearching for specific nix packaging options rarely returns any useful result :( good to learn it now!
