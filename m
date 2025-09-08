From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensordict: 0.9.1 -> 0.10.0
Date: Mon, 08 Sep 2025 22:01:08 +0000
Message-ID: <441191.r3198320966@nixpkgs.nixlore.dev>
In-Reply-To: <441191@nixpkgs.nixlore.dev>
References: <441191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441191#pullrequestreview-3198320966
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `python312Packages.tensordict` & `python313Packages.tensordict`

```
┃        > ERROR Missing dependencies:
┃        >      pybind11[global]
┃        >      pybind11_global==2.13.6
```
