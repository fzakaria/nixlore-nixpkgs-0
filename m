From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.scenedetect: 0.6.6 -> 0.6.7.1
Date: Wed, 07 Jan 2026 09:19:42 +0000
Message-ID: <477598.r3633989693@nixpkgs.nixlore.dev>
In-Reply-To: <477598@nixpkgs.nixlore.dev>
References: <477598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477598#pullrequestreview-3633989693
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey! `buildPythonPackage` has a simpler way of relaxing a dependency error check. You can use [this option](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook) with `click` in the array.
It would result in a much clearer and easier way to relax this dep check.

Example:
```nix
pythonRelaxDeps = [ "click" ];
```
